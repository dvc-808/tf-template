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

