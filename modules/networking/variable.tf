variable "resource_group_name" {
  type = string
  default = "CuongDV47-Intern-Devops"
}

variable "location" {
  type = string
  default = "southeastasia"
}

variable "vnet_config" {
  type = object({
    name          = string
    address_space = list(string)
  })
  default = {
    name          = "vnet-dev-sea"
    address_space = ["10.0.0.0/16"]
  }
}

variable "subnets_config" {
  type = map(object({
    name             = string
    address_prefixes = list(string)
  }))
  default = {
    "app" = {
      name             = "application-subnet"
      address_prefixes = ["10.0.1.0/24"]
    },
    "pve" = {
      name             = "private-endpoint-subnet"
      address_prefixes = ["10.0.2.0/24"]
    }
  }
}

variable "nsgs_config" {
  type = map(object({
    name = string
  }))
  default = {
    "app" = {
      name = "app-nsg"
    },
    "pve" = {
      name = "pve-nsg"
    }
  }
}

variable "key_vault_id" {
  type        = string
  description = "The ID of the Key Vault to create a private endpoint for"
}

variable "container_registry_id" {
  type        = string
  description = "The ID of the Container Registry to create a private endpoint for"
}

variable "storage_account_id" {
  type        = string
  description = "The ID of the Storage Account to create a private endpoint for"
}

variable "private_endpoints_config" {
  type = map(object({
    name                 = string
    private_service_connection_name = string
    subresource_names    = list(string)
    dns_zone_name        = string
    dns_zone_link_name   = string
  }))
  default = {
    "keyvault" = {
      name                 = "pe-kv-dev-sea-001"
      private_service_connection_name = "psc-kv-dev-sea-001"
      subresource_names    = ["vault"]
      dns_zone_name        = "privatelink.vaultcore.azure.net"
      dns_zone_link_name   = "kvdnslink"
    },
    "acr" = {
      name                 = "pe-acr-dev-sea-001"
      private_service_connection_name = "psc-acr-dev-sea-001"
      subresource_names    = ["registry"]
      dns_zone_name        = "privatelink.azurecr.io"
      dns_zone_link_name   = "acrdnslink"
    },
    "storage" = {
      name                 = "pe-storage-dev-sea-001"
      private_service_connection_name = "psc-storage-dev-sea-001"
      subresource_names    = ["blob"]
      dns_zone_name        = "privatelink.blob.core.windows.net"
      dns_zone_link_name   = "storagednslink"
    }
  }
}

variable "common_tags" {
  type = map(string)
  default = {
    "BU"                  = "FHN.NGT"
    "Budget"              = "200"
    "BusinessCriticality" = "Low"
    "DataClassification"  = "Public"
    "Environment"         = "DEV"
    "Expiration"          = "2025-10-30"
    "MonitoringEnable"    = "Yes"
    "OwnerAccount"        = "HungNX22@fpt.com"
    "ProjectKey"          = "FHNNGTDEVOPS"
    "Region"              = "Southeast Asia"
    "TicketID"            = "4169990"
  }
}