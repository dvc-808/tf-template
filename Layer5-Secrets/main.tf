# Get outputs from Layer2-Storage
data "terraform_remote_state" "storage" {
  backend = "azurerm"
  config = {
    resource_group_name  = "CuongDV47-Intern-Devops"
    storage_account_name = "tfstatedinhvietcuong"
    container_name       = "tfstate"
    key                  = "layer2-storage.tfstate"
  }
}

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

resource "azurerm_container_registry_token_password" "acr_token_passwords" {
  for_each = var.acr_repositories
  container_registry_token_id = data.terraform_remote_state.storage.outputs.acr_token_ids[each.key]

  password1 {
    
  }
}

locals {
  # Secrets to store in Key Vault
  kv_secrets = merge({
    # "acr-admin-username" = {
    #   value = data.azurerm_container_registry.acr.admin_username
    # }
    # "acr-admin-password" = {
    #   value = data.azurerm_container_registry.acr.admin_password
    # }
    "storage-primary-connection-string" = {
      value = data.azurerm_storage_account.storage.primary_connection_string
    }
    "storage-primary-access-key" = {
      value = data.azurerm_storage_account.storage.primary_access_key
    }
    },
    # Add ACR token password secrets dynamically (these are resources we create)
    {
      for key in keys(var.acr_repositories) :
      "acr-token-${key}" => {
        value = azurerm_container_registry_token_password.acr_token_passwords[key].password1[0].value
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