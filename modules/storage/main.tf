data "azurerm_client_config" "current" {}
# data "azurerm_virtual_machine" "testvm" {
#   name                = "vm-az-cuong-tep"
#   resource_group_name = var.resource_group_name
# }

locals {
  # Access policies for Key Vault
  kv_access_policies = merge(
    {
      current_user = {
        object_id          = data.azurerm_client_config.current.object_id
        secret_permissions = ["Get", "List", "Set", "Delete", "Recover", "Backup", "Restore"]
      }
    },
    var.workload_identity_principal_id != "" ? {
      workload_identity = {
        object_id          = var.workload_identity_principal_id
        secret_permissions = ["Get", "List"]
      }
    } : {},
    var.aks_kubelet_identity_object_id != "" ? {
      aks_kubelet_identity = {
        object_id          = var.aks_kubelet_identity_object_id
        secret_permissions = ["Get", "List"]
      }
    } : {},
    var.vm_identity_principal_id != "" ? {
      vm_identity = {
        object_id          = var.vm_identity_principal_id
        secret_permissions = ["Get", "List", "Set"]
      }
    } : {}
  )

  # Secrets to store in Key Vault
  kv_secrets = merge({
    "acr-admin-username" = {
      value = azurerm_container_registry.acr.admin_username
    }
    "acr-admin-password" = {
      value = azurerm_container_registry.acr.admin_password
    }
    "storage-primary-connection-string" = {
      value = azurerm_storage_account.storage.primary_connection_string
    }
    "storage-primary-access-key" = {
      value = azurerm_storage_account.storage.primary_access_key
    }
    },  
    # Add ACR token secrets dynamically
    {
      for key, token in azurerm_container_registry_token.acr_tokens :
      "acr-token-${key}" => {
        value = azurerm_container_registry_token_password.acr_token_passwords[key].password1[0].value
      }
    }
  )
}
resource "azurerm_key_vault" "kv" {
  name                          = var.key_vault_config.name
  location                      = var.location
  resource_group_name           = var.resource_group_name
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = var.key_vault_config.sku_name
  soft_delete_retention_days    = var.key_vault_config.soft_delete_retention_days
  purge_protection_enabled      = var.key_vault_config.purge_protection_enabled
  public_network_access_enabled = true

  # Dynamic access policies
  dynamic "access_policy" {
    for_each = local.kv_access_policies
    content {
      tenant_id          = data.azurerm_client_config.current.tenant_id
      object_id          = access_policy.value.object_id
      secret_permissions = access_policy.value.secret_permissions
    }
  }

  network_acls {
    default_action = "Deny"
    bypass         = "AzureServices"
  }
  
  tags = var.common_tags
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
  
  tags = var.common_tags
}

# Create ACR Scope Maps for each repository (pull-only access)
resource "azurerm_container_registry_scope_map" "acr_scope_maps" {
  for_each = var.acr_repositories

  name                    = "${each.value.name}-pull-scope"
  container_registry_name = azurerm_container_registry.acr.name
  resource_group_name     = var.resource_group_name
  
  actions = [
    "repositories/${each.value.name}/content/read",
    "repositories/${each.value.name}/metadata/read"
  ]
}

# Create ACR Tokens for each scope map (no expiration)
resource "azurerm_container_registry_token" "acr_tokens" {
  for_each = var.acr_repositories

  name                    = "${each.value.name}-pull-token"
  container_registry_name = azurerm_container_registry.acr.name
  resource_group_name     = var.resource_group_name
  scope_map_id           = azurerm_container_registry_scope_map.acr_scope_maps[each.key].id
  enabled                = true
}


resource "azurerm_container_registry_token_password" "acr_token_passwords" {
  for_each = var.acr_repositories
  container_registry_token_id = azurerm_container_registry_token.acr_tokens[each.key].id

  password1 {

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
  
  tags = var.common_tags
}

# Store all secrets in Key Vault using for_each
resource "azurerm_key_vault_secret" "secrets" {
  for_each = local.kv_secrets

  name         = each.key
  value        = each.value.value
  key_vault_id = azurerm_key_vault.kv.id

  depends_on = [
    azurerm_key_vault.kv  
  ]
}
