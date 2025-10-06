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

output "container_registry_admin_username" {
  value       = azurerm_container_registry.acr.admin_username
  description = "The admin username for the Container Registry"
  sensitive   = true
}

output "container_registry_admin_password" {
  value       = azurerm_container_registry.acr.admin_password
  description = "The admin password for the Container Registry"
  sensitive   = true
}

output "storage_account_primary_connection_string" {
  value       = azurerm_storage_account.storage.primary_connection_string
  description = "The primary connection string for the Storage Account"
  sensitive   = true
}

output "storage_account_primary_access_key" {
  value       = azurerm_storage_account.storage.primary_access_key
  description = "The primary access key for the Storage Account"
  sensitive   = true
}