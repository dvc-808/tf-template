# Data sources to get existing resources from Layer2
data "azurerm_key_vault" "kv" {
  name                = var.key_vault_name
  resource_group_name = var.resource_group_name
}

data "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = var.resource_group_name
}

data "azurerm_storage_account" "storage" {
  name                = var.storage_account_name
  resource_group_name = var.resource_group_name
}

data "azurerm_container_registry_token" "acr_tokens" {
  for_each = var.acr_repositories

  name                    = "${each.value.name}-pull-token"
  container_registry_name = data.azurerm_container_registry.acr.name
  resource_group_name     = var.resource_group_name
}

data "azurerm_container_registry_token_password" "acr_token_passwords" {
  for_each = var.acr_repositories

  container_registry_token_id = data.azurerm_container_registry_token.acr_tokens[each.key].id
}

locals {
  # Secrets to store in Key Vault
  kv_secrets = merge({
    "acr-admin-username" = {
      value = data.azurerm_container_registry.acr.admin_username
    }
    "acr-admin-password" = {
      value = data.azurerm_container_registry.acr.admin_password
    }
    "storage-primary-connection-string" = {
      value = data.azurerm_storage_account.storage.primary_connection_string
    }
    "storage-primary-access-key" = {
      value = data.azurerm_storage_account.storage.primary_access_key
    }
    },
    # Add ACR token secrets dynamically
    {
      for key in keys(var.acr_repositories) :
      "acr-token-${key}" => {
        value = data.azurerm_container_registry_token_password.acr_token_passwords[key].password1[0].value
      }
    }
  )
}

# Store all secrets in Key Vault using for_each
resource "azurerm_key_vault_secret" "secrets" {
  for_each = local.kv_secrets

  name         = each.key
  value        = each.value.value
  key_vault_id = data.azurerm_key_vault.kv.id
}

