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

# AKS Module
module "AKS" {
  source = "../modules/AKS"

  resource_group_name = var.resource_group_name
  location            = var.location
  aks_subnet_id       = data.terraform_remote_state.networking.outputs.application_subnet_id
}

