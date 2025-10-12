# Network Security Group for VMs
resource "azurerm_network_security_group" "vm_nsg" {
  name                = var.vm_nsg_config.name
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = var.common_tags
}

# NSG Rules for VM access - Created as separate resources
resource "azurerm_network_security_rule" "vm_nsg_rules" {
  for_each = var.vm_nsg_config.rules

  name                        = each.value.name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.vm_nsg.name
}

# Public IP for NAT Gateway
resource "azurerm_public_ip" "nat_gateway_ip" {
  name                = var.nat_gateway_config.public_ip_name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = var.common_tags
}

# NAT Gateway
resource "azurerm_nat_gateway" "nat_gateway" {
  name                = var.nat_gateway_config.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = "Standard"

  tags = var.common_tags
}

# Associate NAT Gateway with Public IP
resource "azurerm_nat_gateway_public_ip_association" "nat_gateway_ip_assoc" {
  nat_gateway_id       = azurerm_nat_gateway.nat_gateway.id
  public_ip_address_id = azurerm_public_ip.nat_gateway_ip.id
}

# Associate NAT Gateway with Application Subnet
resource "azurerm_subnet_nat_gateway_association" "nat_gateway_subnet_assoc" {
  subnet_id      = var.application_subnet_id
  nat_gateway_id = azurerm_nat_gateway.nat_gateway.id
}

# Public IPs for VMs (when assigned)
resource "azurerm_public_ip" "vm_public_ips" {
  for_each = {
    for k, v in var.vms_config : k => v
    if v.assign_public_ip && (v.image_type == "marketplace" || (v.image_type == "managed_image" && v.managed_image_id != ""))
  }

  name                = "${each.value.name}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = var.common_tags
}

# Network Interfaces for all VMs
resource "azurerm_network_interface" "vm_nics" {
  for_each = {
    for k, v in var.vms_config : k => v
    if v.image_type == "marketplace" || (v.image_type == "managed_image" && v.managed_image_id != "")
  }

  name                = "${each.value.name}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.application_subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = each.value.assign_public_ip ? azurerm_public_ip.vm_public_ips[each.key].id : null
  }

  tags = var.common_tags
}

# Associate NSG with all VM NICs
resource "azurerm_network_interface_security_group_association" "vm_nic_nsg_assoc" {
  for_each = azurerm_network_interface.vm_nics

  network_interface_id      = each.value.id
  network_security_group_id = azurerm_network_security_group.vm_nsg.id
}

# VMs with System Assigned Managed Identity and Optional Trusted Launch
resource "azurerm_linux_virtual_machine" "vms" {
  for_each = {
    for k, v in var.vms_config : k => v
    if v.image_type == "marketplace" || (v.image_type == "managed_image" && v.managed_image_id != "")
  }

  name                            = each.value.name
  location                        = var.location
  resource_group_name             = var.resource_group_name
  size                            = each.value.vm_size
  # For specialized images, credentials are required but ignored by Azure
  admin_username                  = var.vm_admin_username
  admin_password                  = var.vm_admin_password
  disable_password_authentication = false
  secure_boot_enabled             = each.value.enable_trusted_launch
  vtpm_enabled                    = each.value.enable_trusted_launch

  network_interface_ids = [
    azurerm_network_interface.vm_nics[each.key].id,
  ]

  os_disk {
    caching                  = "ReadWrite"
    storage_account_type     = "Standard_LRS"
  }

  # Conditional image source based on image_type
  dynamic "source_image_reference" {
    for_each = each.value.image_type == "marketplace" && each.value.image_reference != null ? [each.value.image_reference] : []
    content {
      publisher = source_image_reference.value.publisher
      offer     = source_image_reference.value.offer
      sku       = source_image_reference.value.sku
      version   = source_image_reference.value.version
    }
  }

  source_image_id = each.value.image_type == "managed_image" ? each.value.managed_image_id : null

  identity {
    type = "SystemAssigned"
  }

  tags = var.common_tags
}

