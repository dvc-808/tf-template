module "storage" {
  source                          = "./modules/storage"
  resource_group_name             = var.resource_group_name
  location                        = var.location
  workload_identity_principal_id  = module.AKS.workload_identity_principal_id
  aks_kubelet_identity_object_id  = module.AKS.kubelet_identity
  key_vault_private_endpoint      = module.Networking.key_vault_private_endpoint_id
  
  depends_on = [module.Networking]
}

module "Networking" {
  source                 = "./modules/networking"
  resource_group_name    = var.resource_group_name
  location               = var.location
  key_vault_id          = module.storage.key_vault_id
  container_registry_id = module.storage.container_registry_id
  storage_account_id    = module.storage.storage_account_id
#   vnet_config         = var.vnet_config
#   subnets_config      = var.subnets_config
#   nsgs_config         = var.nsgs_config
}

module "AKS" {
  source              = "./modules/AKS"
  resource_group_name = var.resource_group_name
  location            = var.location
  aks_subnet_id       = module.Networking.application_subnet_id
}
