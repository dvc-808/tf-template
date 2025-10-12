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

output "container_registry_admin_password_secret_id" {
  value       = azurerm_key_vault_secret.secrets["acr-admin-password"].id
  description = "Key Vault secret ID for ACR admin password"
}

output "storage_account_connection_string_secret_id" {
  value       = azurerm_key_vault_secret.secrets["storage-primary-connection-string"].id
  description = "Key Vault secret ID for Storage Account connection string"
}

output "storage_account_access_key_secret_id" {
  value       = azurerm_key_vault_secret.secrets["storage-primary-access-key"].id
  description = "Key Vault secret ID for Storage Account access key"
}

output "acr_token_secrets" {
  value = {
    for key in keys(var.acr_repositories) : key => {
      secret_name = "acr-token-${key}"
      secret_id   = azurerm_key_vault_secret.secrets["acr-token-${key}"].id
    }
  }
  description = "Map of ACR token Key Vault secrets"
}

