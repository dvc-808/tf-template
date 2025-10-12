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

output "acr_token_ids" {
  value = {
    for k, token in azurerm_container_registry_token.acr_tokens : k => token.id
  }
  description = "Map of ACR token IDs for password generation"
}