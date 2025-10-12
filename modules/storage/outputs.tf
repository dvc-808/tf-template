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