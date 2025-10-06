variable "resource_group_name" {
  type = string
  default = "CuongDV47-Intern-Devops"
}

variable "location" {
  type    = string
  default = "southeastasia"
}

variable "aks_subnet_id" {
  type        = string
  description = "The subnet ID where AKS node pools will be deployed"
}

variable "workload_identity_config" {
  type = object({
    identity_name             = string
    service_account_name      = string
    service_account_namespace = string
  })
  description = "Configuration for workload identity"
  default = {
    identity_name             = "aks-workload-identity"
    service_account_name      = "workload-sa"
    service_account_namespace = "default"
  }
}
