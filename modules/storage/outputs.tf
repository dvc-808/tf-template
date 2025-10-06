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