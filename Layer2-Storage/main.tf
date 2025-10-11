# Data source to get AKS outputs (optional - only if Layer4 has been deployed)
data "terraform_remote_state" "compute" {
  backend = "azurerm"
  config = {
    resource_group_name  = "CuongDV47-Intern-Devops"
    storage_account_name = "tfstatedinhvietcuong"
    container_name       = "tfstate"
    key                  = "layer4-compute.tfstate"
  }
}

# Data source to get VM outputs (optional - only if Layer5 has been deployed)
data "terraform_remote_state" "utils" {
  backend = "azurerm"
  config = {
    resource_group_name  = "CuongDV47-Intern-Devops"
    storage_account_name = "tfstatedinhvietcuong"
    container_name       = "tfstate"
    key                  = "layer5-utils.tfstate"
  }
}

# Storage Module
module "storage" {
  source = "../modules/storage"

  resource_group_name = var.resource_group_name
  location            = var.location

  # Optional: Add AKS identities for Key Vault access if Layer4 exists
  # If Layer4 doesn't exist yet, these will use empty string defaults
  workload_identity_principal_id = try(data.terraform_remote_state.compute.outputs.workload_identity_principal_id, "")
  aks_kubelet_identity_object_id = try(data.terraform_remote_state.compute.outputs.kubelet_identity, "")
  
  # Optional: Add VM identity for Key Vault access if Layer5 exists
  vm_identity_principal_id = try(data.terraform_remote_state.utils.outputs.vm_identity_principal_id, "")
}

