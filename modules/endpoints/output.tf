output "private_endpoints" {
  description = "Map of all private endpoints for dependency management"
  value       = azurerm_private_endpoint.pe
}

output "private_endpoint_ids" {
  description = "Map of private endpoint IDs"
  value       = { for k, v in azurerm_private_endpoint.pe : k => v.id }
}

output "key_vault_private_endpoint_id" {
  description = "The ID of the Key Vault private endpoint"
  value       = azurerm_private_endpoint.pe["keyvault"].id
}

output "acr_private_endpoint_id" {
  description = "The ID of the ACR private endpoint"
  value       = azurerm_private_endpoint.pe["acr"].id
}

output "storage_private_endpoint_id" {
  description = "The ID of the Storage Account private endpoint"
  value       = azurerm_private_endpoint.pe["storage"].id
}

output "private_dns_zones" {
  description = "Map of all private DNS zones"
  value       = azurerm_private_dns_zone.dns_zone
}

output "private_dns_zone_ids" {
  description = "Map of private DNS zone IDs"
  value       = { for k, v in azurerm_private_dns_zone.dns_zone : k => v.id }
}

output "dns_zone_links" {
  description = "Map of all DNS zone virtual network links"
  value       = azurerm_private_dns_zone_virtual_network_link.dns_zone_link
}

