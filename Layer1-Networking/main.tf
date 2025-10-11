# module "storage" {
#   source                          = "../modules/storage"
#   resource_group_name             = var.resource_group_name
#   location                        = var.location
#   workload_identity_principal_id  = module.AKS.workload_identity_principal_id
#   aks_kubelet_identity_object_id  = module.AKS.kubelet_identity
#   key_vault_private_endpoint      = module.Networking.key_vault_private_endpoint_id
# }

module "Networking" {
  source              = "../modules/networking"
  resource_group_name = var.resource_group_name
  location            = var.location
}

# module "AKS" {
#   source              = "../modules/AKS"
#   resource_group_name = var.resource_group_name
#   location            = var.location
#   aks_subnet_id       = module.Networking.application_subnet_id
# }
