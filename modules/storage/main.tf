data "azurerm_client_config" "current" {}
data "azurerm_virtual_machine" "testvm" {
  name                = "vm-az-cuong-tep"
  resource_group_name = var.resource_group_name
}

resource "azurerm_key_vault" "kv" {
  name                          = var.key_vault_config.name
  location                      = var.location
  resource_group_name           = var.resource_group_name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = var.key_vault_config.sku_name
  soft_delete_retention_days    = var.key_vault_config.soft_delete_retention_days
  purge_protection_enabled      = var.key_vault_config.purge_protection_enabled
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

# Access policy for AKS workload identity to read secrets
resource "azurerm_key_vault_access_policy" "workload_identity" {
  key_vault_id = azurerm_key_vault.kv.id
  tenant_id    = data.azurerm_client_config.current.tenant_id
  object_id    = var.workload_identity_principal_id

  secret_permissions = [
    "Get",
    "List"
  ]
}

resource "azurerm_container_registry" "acr" {
  name                          = var.container_registry_config.name
  location                      = var.location
  resource_group_name           = var.resource_group_name
  sku                          = var.container_registry_config.sku
  # Enable admin credentials for authentication without role assignments
  admin_enabled                = true
  public_network_access_enabled = var.container_registry_config.public_network_access_enabled

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_storage_account" "storage" {
  name                          = var.storage_account_config.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  account_tier                  = var.storage_account_config.account_tier
  account_replication_type      = var.storage_account_config.account_replication_type
  account_kind                  = var.storage_account_config.account_kind
  public_network_access_enabled = false

  network_rules {
    default_action = "Deny"
    bypass         = ["AzureServices"]
  }
}
