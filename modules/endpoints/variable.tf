variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region location"
}

variable "private_endpoint_subnet_id" {
  type        = string
  description = "The ID of the subnet for private endpoints"
}

variable "vnet_id" {
  type        = string
  description = "The ID of the Virtual Network for DNS zone links"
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
    name                            = string
    private_service_connection_name = string
    subresource_names               = list(string)
    dns_zone_name                   = string
    dns_zone_link_name              = string
  }))
  description = "Configuration for private endpoints and their DNS zones"
  default = {
    "keyvault" = {
      name                            = "pe-kv-dev-sea-001"
      private_service_connection_name = "psc-kv-dev-sea-001"
      subresource_names               = ["vault"]
      dns_zone_name                   = "privatelink.vaultcore.azure.net"
      dns_zone_link_name              = "kvdnslink"
    },
    "acr" = {
      name                            = "pe-acr-dev-sea-001"
      private_service_connection_name = "psc-acr-dev-sea-001"
      subresource_names               = ["registry"]
      dns_zone_name                   = "privatelink.azurecr.io"
      dns_zone_link_name              = "acrdnslink"
    },
    "storage" = {
      name                            = "pe-storage-dev-sea-001"
      private_service_connection_name = "psc-storage-dev-sea-001"
      subresource_names               = ["blob"]
      dns_zone_name                   = "privatelink.blob.core.windows.net"
      dns_zone_link_name              = "storagednslink"
    }
  }
}

variable "common_tags" {
  type        = map(string)
  description = "Common tags to apply to all resources"
  default = {
    BU                  = "FHN.NGT"
    Budget              = "200"
    BusinessCriticality = "Low"
    DataClassification  = "Public"
    Environment         = "DEV"
    Expiration          = "2025-10-30"
    MonitoringEnable    = "Yes"
    OwnerAccount        = "HungNX22@fpt.com"
    ProjectKey          = "FHNNGTDEVOPS"
    Region              = "Southeast Asia"
    TicketID            = "4169990"
  }
}

