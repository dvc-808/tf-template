data "azurerm_client_config" "current" {}
locals {
  # Map private endpoint keys to their resource IDs
  resource_ids = {
    "keyvault" = var.key_vault_id
    "storage"  = var.storage_account_id
    "acr"      = var.container_registry_id
  }
}

resource "azurerm_network_security_group" "nsg" {
  for_each            = var.nsgs_config
  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_virtual_network" "vnet" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = var.vnet_config.name
  address_space       = var.vnet_config.address_space
  

  dynamic "subnet" {
    for_each = var.subnets_config
    content {
      name             = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
      security_group   = azurerm_network_security_group.nsg[subnet.key].id
    }
  }
}

# Private Endpoints
resource "azurerm_private_endpoint" "pe" {
  for_each            = var.private_endpoints_config
  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = "${azurerm_virtual_network.vnet.id}/subnets/${var.subnets_config["pve"].name}"
  
  private_service_connection {
    name                           = each.value.private_service_connection_name
    private_connection_resource_id = local.resource_ids[each.key]
    is_manual_connection          = false
    subresource_names             = each.value.subresource_names
  }

  private_dns_zone_group {
    name                 = "privatednszonegroup"
    private_dns_zone_ids = [azurerm_private_dns_zone.dns_zone[each.key].id]
  }
}

# Private DNS Zones
resource "azurerm_private_dns_zone" "dns_zone" {
  for_each            = var.private_endpoints_config
  name                = each.value.dns_zone_name
  resource_group_name = var.resource_group_name
}

# Private DNS Zone Virtual Network Links
resource "azurerm_private_dns_zone_virtual_network_link" "dns_zone_link" {
  for_each              = var.private_endpoints_config
  name                  = each.value.dns_zone_link_name
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.dns_zone[each.key].name
  virtual_network_id    = azurerm_virtual_network.vnet.id
  registration_enabled  = false
}
