output "key_vault_id" {
  value       = azurerm_key_vault.kv.id
  description = "The ID of the Key Vault"
}

output "key_vault_name" {
  value       = azurerm_key_vault.kv.name
  description = "The name of the Key Vault"
}

output "storage_account_id" {
  value       = azurerm_storage_account.storage.id
  description = "The ID of the Storage Account"
}

output "storage_account_name" {
  value       = azurerm_storage_account.storage.name
  description = "The name of the Storage Account"
}

output "container_registry_id" {
  value       = azurerm_container_registry.acr.id
  description = "The ID of the Container Registry"
}

output "container_registry_name" {
  value       = azurerm_container_registry.acr.name
  description = "The name of the Container Registry"
}

output "container_registry_login_server" {
  value       = azurerm_container_registry.acr.login_server
  description = "The login server URL for the Container Registry"
}

output "key_vault_secrets" {
  value = {
    for key, secret in azurerm_key_vault_secret.secrets : key => {
      id   = secret.id
      name = secret.name
    }
  }
  description = "Map of all Key Vault secrets with their IDs and names"
}

output "container_registry_admin_username_secret_id" {
  value       = azurerm_key_vault_secret.secrets["acr-admin-username"].id
  description = "Key Vault secret ID for ACR admin username"
}

output "container_registry_admin_username_secret_name" {
  value       = azurerm_key_vault_secret.secrets["acr-admin-username"].name
  description = "Key Vault secret name for ACR admin username"
}

output "container_registry_admin_password_secret_id" {
  value       = azurerm_key_vault_secret.secrets["acr-admin-password"].id
  description = "Key Vault secret ID for ACR admin password"
}

output "container_registry_admin_password_secret_name" {
  value       = azurerm_key_vault_secret.secrets["acr-admin-password"].name
  description = "Key Vault secret name for ACR admin password"
}

output "storage_account_connection_string_secret_id" {
  value       = azurerm_key_vault_secret.secrets["storage-primary-connection-string"].id
  description = "Key Vault secret ID for Storage Account connection string"
}

output "storage_account_connection_string_secret_name" {
  value       = azurerm_key_vault_secret.secrets["storage-primary-connection-string"].name
  description = "Key Vault secret name for Storage Account connection string"
}

output "storage_account_access_key_secret_id" {
  value       = azurerm_key_vault_secret.secrets["storage-primary-access-key"].id
  description = "Key Vault secret ID for Storage Account access key"
}

output "storage_account_access_key_secret_name" {
  value       = azurerm_key_vault_secret.secrets["storage-primary-access-key"].name
  description = "Key Vault secret name for Storage Account access key"
}

output "acr_tokens" {
  value = {
    for key, token in azurerm_container_registry_token.acr_tokens : key => {
      name      = token.name
      id        = token.id
      scope_map = azurerm_container_registry_scope_map.acr_scope_maps[key].name
    }
  }
  description = "Map of ACR tokens with their details"
}

output "acr_token_secrets" {
  value = {
    for key in keys(var.acr_repositories) : key => {
      secret_name = "acr-token-${key}"
      secret_id   = azurerm_key_vault_secret.secrets["acr-token-${key}"].id
      token_name  = azurerm_container_registry_token.acr_tokens[key].name
    }
  }
  description = "Map of ACR token Key Vault secrets"
}

output "acr_scope_maps" {
  value = {
    for key, scope_map in azurerm_container_registry_scope_map.acr_scope_maps : key => {
      name    = scope_map.name
      id      = scope_map.id
      actions = scope_map.actions
    }
  }
  description = "Map of ACR scope maps with their details"
}