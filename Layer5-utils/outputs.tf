output "vms" {
  description = "Map of all VMs with their details"
  value       = module.utils.vms
}

output "vm_ids" {
  description = "Map of VM IDs"
  value       = module.utils.vm_ids
}

output "vm_identity_principal_id" {
  description = "The principal ID of the standard VM's system assigned managed identity"
  value       = module.utils.vm_identity_principal_id
}

output "sonarqube_vm_identity_principal_id" {
  description = "The principal ID of the SonarQube VM's system assigned managed identity"
  value       = module.utils.sonarqube_vm_identity_principal_id
}

output "vm_private_ips" {
  description = "Map of VM private IP addresses"
  value       = module.utils.vm_private_ips
}

output "vm_public_ips" {
  description = "Map of VM public IP addresses (only for VMs with public IPs)"
  value       = module.utils.vm_public_ips
}

output "nat_gateway_id" {
  description = "The ID of the NAT Gateway"
  value       = module.utils.nat_gateway_id
}

output "nat_gateway_public_ip" {
  description = "The public IP address of the NAT Gateway"
  value       = module.utils.nat_gateway_public_ip
}

