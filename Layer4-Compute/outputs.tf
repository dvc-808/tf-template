output "client_certificate" {
  value       = module.AKS.client_certificate
  sensitive   = true
  description = "The Kubernetes client certificate"
}

output "kube_config" {
  value       = module.AKS.kube_config
  sensitive   = true
  description = "The raw kubeconfig for connecting to the AKS cluster"
}

output "oidc_issuer_url" {
  description = "The OIDC issuer URL that is used for workload identity"
  value       = module.AKS.oidc_issuer_url
}

output "kubelet_identity" {
  description = "The kubelet identity object ID for role assignments"
  value       = module.AKS.kubelet_identity
}

output "cluster_identity" {
  description = "The cluster managed identity object ID"
  value       = module.AKS.cluster_identity
}

output "cluster_id" {
  description = "The AKS cluster resource ID"
  value       = module.AKS.cluster_id
}

output "workload_identity_client_id" {
  description = "The client ID of the workload identity"
  value       = module.AKS.workload_identity_client_id
}

output "workload_identity_principal_id" {
  description = "The principal ID of the workload identity for role assignments"
  value       = module.AKS.workload_identity_principal_id
}

output "workload_identity_id" {
  description = "The resource ID of the workload identity"
  value       = module.AKS.workload_identity_id
}

