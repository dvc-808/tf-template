module "Networking" {
  source              = "./modules/networking"
  resource_group_name = var.resource_group_name
  location            = var.location
#   vnet_config         = var.vnet_config
#   subnets_config      = var.subnets_config
#   nsgs_config         = var.nsgs_config
}