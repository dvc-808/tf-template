terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.47.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "CuongDV47-Intern-Devops"
    storage_account_name = "tfstatedinhvietcuong"
    container_name       = "tfstate"
    key                  = "layer2-storage.tfstate"
  }
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = true
    }
  }
}

