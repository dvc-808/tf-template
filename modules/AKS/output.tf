output "client_certificate" {
  value     = azurerm_kubernetes_cluster.example.kube_config[0].client_certificate
  sensitive = true
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.example.kube_config_raw
  sensitive = true
}

# Workload Identity outputs for Azure service authentication
output "oidc_issuer_url" {
  description = "The OIDC issuer URL that is used for workload identity"
  value       = azurerm_kubernetes_cluster.example.oidc_issuer_url
}

output "kubelet_identity" {
  description = "The kubelet identity object ID for role assignments"
  value       = azurerm_kubernetes_cluster.example.kubelet_identity[0].object_id
}

output "cluster_identity" {
  description = "The cluster managed identity object ID"
  value       = azurerm_kubernetes_cluster.example.identity[0].principal_id
}

output "cluster_id" {
  description = "The AKS cluster resource ID"
  value       = azurerm_kubernetes_cluster.example.id
}

output "workload_identity_client_id" {
  description = "The client ID of the workload identity"
  value       = azurerm_user_assigned_identity.workload_identity.client_id
}

output "workload_identity_principal_id" {
  description = "The principal ID of the workload identity for role assignments"
  value       = azurerm_user_assigned_identity.workload_identity.principal_id
}

output "workload_identity_id" {
  description = "The resource ID of the workload identity"
  value       = azurerm_user_assigned_identity.workload_identity.id
}