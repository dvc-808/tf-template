output "private_endpoints" {
  value       = module.endpoints.private_endpoints
  description = "Map of all private endpoints with their details"
}

output "private_dns_zones" {
  value       = module.endpoints.private_dns_zones
  description = "Map of all private DNS zones"
}

output "key_vault_private_endpoint_id" {
  value       = module.endpoints.key_vault_private_endpoint_id
  description = "The ID of the Key Vault private endpoint"
}

output "acr_private_endpoint_id" {
  value       = module.endpoints.acr_private_endpoint_id
  description = "The ID of the Container Registry private endpoint"
}

output "storage_private_endpoint_id" {
  value       = module.endpoints.storage_private_endpoint_id
  description = "The ID of the Storage Account private endpoint"
}

