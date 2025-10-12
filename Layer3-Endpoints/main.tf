# Data source to get networking outputs from Layer1
data "terraform_remote_state" "networking" {
  backend = "azurerm"
  config = {
    resource_group_name  = "CuongDV47-Intern-Devops"
    storage_account_name = "tfstatedinhvietcuong"
    container_name       = "tfstate"
    key                  = "layer1-networking.tfstate"
  }
}

# Data source to get storage outputs from Layer2
data "terraform_remote_state" "storage" {
  backend = "azurerm"
  config = {
    resource_group_name  = "CuongDV47-Intern-Devops"
    storage_account_name = "tfstatedinhvietcuong"
    container_name       = "tfstate"
    key                  = "layer2-storage.tfstate"
  }
}

# Endpoints Module
module "endpoints" {
  source = "../modules/endpoints"

  resource_group_name        = var.resource_group_name
  location                   = var.location
  private_endpoint_subnet_id = data.terraform_remote_state.networking.outputs.private_endpoint_subnet_id
  vnet_id                    = data.terraform_remote_state.networking.outputs.vnet_id
  key_vault_id               = data.terraform_remote_state.storage.outputs.key_vault_id
  container_registry_id      = data.terraform_remote_state.storage.outputs.container_registry_id
  storage_account_id         = data.terraform_remote_state.storage.outputs.storage_account_id
}

