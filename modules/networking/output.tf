output "vnet_id" {
  description = "The ID of the Virtual Network"
  value       = azurerm_virtual_network.vnet.id
}

output "application_subnet_id" {
  description = "The ID of the application subnet for AKS"
  value       = "${azurerm_virtual_network.vnet.id}/subnets/${var.subnets_config["app"].name}"
}

output "private_endpoint_subnet_id" {
  description = "The ID of the private endpoint subnet"
  value       = "${azurerm_virtual_network.vnet.id}/subnets/${var.subnets_config["pve"].name}"
}


