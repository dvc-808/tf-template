module "Networking" {
  source              = "../modules/networking"
  resource_group_name = var.resource_group_name
  location            = var.location
}

