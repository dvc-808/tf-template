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

# Data source to get managed image
data "azurerm_image" "sonarqube_image" {
  name                = var.sonarqube_managed_image_name
  resource_group_name = var.resource_group_name
}

# Utils Module
module "utils" {
  source = "../modules/utils"

  resource_group_name   = var.resource_group_name
  location              = var.location
  application_subnet_id = data.terraform_remote_state.networking.outputs.application_subnet_id
  vnet_id               = data.terraform_remote_state.networking.outputs.vnet_id

  vms_config = {
    "runner" = {
      name             = "vm-az-cuong-tep"
      vm_size          = "Standard_B1ls"
      image_type       = "marketplace"
      managed_image_id = ""
      assign_public_ip = false
      image_reference = {
        publisher = "Canonical"
        offer     = "ubuntu-24_04-lts"
        sku       = "server"
        version   = "latest"
      }
    }
    "sonarqube" = {
      name             = "vm-az-sonarqube"
      vm_size          = "Standard_B2s"
      image_type       = "managed_image"
      managed_image_id = data.azurerm_image.sonarqube_image.id
      assign_public_ip = true
      image_reference  = null
    }
  }
}

