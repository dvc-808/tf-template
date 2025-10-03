data "azurerm_client_config" "current" {}
data "azurerm_virtual_machine" "testvm" {
  name                = "vm-az-cuong-tep"
  resource_group_name = var.resource_group_name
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

# Key Vault resource
resource "azurerm_key_vault" "kv" {
  name                       = "kv-dvcdangcapvippro"
  location                   = var.location
  resource_group_name        = var.resource_group_name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                  = "standard"
  soft_delete_retention_days = 7
  purge_protection_enabled   = false
  public_network_access_enabled = false

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_virtual_machine.testvm.identity[0].principal_id

    secret_permissions = [
      "Get", "List", "Delete", "Set"
    ]
  }

  network_acls {
    default_action = "Deny"
    bypass         = "AzureServices"
  }
}


resource "azurerm_private_endpoint" "kv_pe" {
  name                = "pe-kv-dev-sea-001"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id          = "${azurerm_virtual_network.vnet.id}/subnets/${var.subnets_config["pve"].name}"

  private_service_connection {
    name                           = "psc-kv-dev-sea-001"
    private_connection_resource_id = azurerm_key_vault.kv.id
    is_manual_connection          = false
    subresource_names             = ["vault"]
  }

  private_dns_zone_group {
    name                 = "privatednszonegroup"
    private_dns_zone_ids = [azurerm_private_dns_zone.kv_zone.id]
  }
}

# Private DNS zone for Key Vault
resource "azurerm_private_dns_zone" "kv_zone" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = var.resource_group_name
}

# Link the private DNS zone to the VNet
resource "azurerm_private_dns_zone_virtual_network_link" "kv_zone_link" {
  name                  = "kvdnslink"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.kv_zone.name
  virtual_network_id    = azurerm_virtual_network.vnet.id
  registration_enabled  = false
}

