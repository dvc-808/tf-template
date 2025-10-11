terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.47.0"
    }
  }

  backend "azurerm" {
    resource_group_name   = "CuongDV47-Intern-Devops"
    storage_account_name  = "tfstatedinhvietcuong"
    container_name        = "tfstate"
    key                   = "layer1-networking.tfstate"
  }
}

provider "azurerm" {
  features {}
}