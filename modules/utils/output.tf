output "vms" {
  description = "Map of all VMs with their details"
  value = {
    for k, vm in azurerm_linux_virtual_machine.vms : k => {
      id         = vm.id
      name       = vm.name
      private_ip = azurerm_network_interface.vm_nics[k].private_ip_address
      identity = {
        principal_id = vm.identity[0].principal_id
        tenant_id    = vm.identity[0].tenant_id
      }
    }
  }
}

output "vm_ids" {
  description = "Map of VM IDs"
  value       = { for k, vm in azurerm_linux_virtual_machine.vms : k => vm.id }
}

output "vm_identity_principal_id" {
  description = "The principal ID of the standard VM's system assigned managed identity"
  value       = try(azurerm_linux_virtual_machine.vms["standard"].identity[0].principal_id, null)
}

output "sonarqube_vm_identity_principal_id" {
  description = "The principal ID of the SonarQube VM's system assigned managed identity"
  value       = try(azurerm_linux_virtual_machine.vms["sonarqube"].identity[0].principal_id, null)
}

output "vm_private_ips" {
  description = "Map of VM private IP addresses"
  value       = { for k, nic in azurerm_network_interface.vm_nics : k => nic.private_ip_address }
}

output "vm_public_ips" {
  description = "Map of VM public IP addresses (only for VMs with public IPs)"
  value       = { for k, pip in azurerm_public_ip.vm_public_ips : k => pip.ip_address }
}

output "nat_gateway_id" {
  description = "The ID of the NAT Gateway"
  value       = azurerm_nat_gateway.nat_gateway.id
}

output "nat_gateway_name" {
  description = "The name of the NAT Gateway"
  value       = azurerm_nat_gateway.nat_gateway.name
}

output "nat_gateway_public_ip" {
  description = "The public IP address of the NAT Gateway"
  value       = azurerm_public_ip.nat_gateway_ip.ip_address
}

