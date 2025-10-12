output "vnet_id" {
  description = "The ID of the Virtual Network"
  value       = module.Networking.vnet_id
}

output "application_subnet_id" {
  description = "The ID of the application subnet"
  value       = module.Networking.application_subnet_id
}

output "private_endpoint_subnet_id" {
  description = "The ID of the private endpoint subnet"
  value       = module.Networking.private_endpoint_subnet_id
}

output "private_endpoints" {
  description = "Map of all private endpoints"
  value       = module.endpoints.private_endpoints
}

output "private_endpoint_ids" {
  description = "Map of private endpoint IDs"
  value       = module.endpoints.private_endpoint_ids
}

output "key_vault_private_endpoint_id" {
  description = "The ID of the Key Vault private endpoint"
  value       = module.endpoints.key_vault_private_endpoint_id
}

output "acr_private_endpoint_id" {
  description = "The ID of the ACR private endpoint"
  value       = module.endpoints.acr_private_endpoint_id
}

output "storage_private_endpoint_id" {
  description = "The ID of the Storage Account private endpoint"
  value       = module.endpoints.storage_private_endpoint_id
}

output "private_dns_zones" {
  description = "Map of all private DNS zones"
  value       = module.endpoints.private_dns_zones
}

output "private_dns_zone_ids" {
  description = "Map of private DNS zone IDs"
  value       = module.endpoints.private_dns_zone_ids
}

output "dns_zone_links" {
  description = "Map of all DNS zone virtual network links"
  value       = module.endpoints.dns_zone_links
}

