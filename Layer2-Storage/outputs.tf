output "key_vault_id" {
  value       = module.storage.key_vault_id
  description = "The ID of the Key Vault"
}

output "key_vault_name" {
  value       = module.storage.key_vault_name
  description = "The name of the Key Vault"
}

output "storage_account_id" {
  value       = module.storage.storage_account_id
  description = "The ID of the Storage Account"
}

output "storage_account_name" {
  value       = module.storage.storage_account_name
  description = "The name of the Storage Account"
}

output "container_registry_id" {
  value       = module.storage.container_registry_id
  description = "The ID of the Container Registry"
}

output "container_registry_name" {
  value       = module.storage.container_registry_name
  description = "The name of the Container Registry"
}

output "container_registry_login_server" {
  value       = module.storage.container_registry_login_server
  description = "The login server URL for the Container Registry"
}

output "key_vault_secrets" {
  value       = module.storage.key_vault_secrets
  description = "Map of all Key Vault secrets with their IDs and names"
}

output "acr_tokens" {
  value       = module.storage.acr_tokens
  description = "Map of ACR tokens with their details"
}

output "acr_token_secrets" {
  value       = module.storage.acr_token_secrets
  description = "Map of ACR token Key Vault secrets"
}

output "acr_scope_maps" {
  value       = module.storage.acr_scope_maps
  description = "Map of ACR scope maps with their details"
}

