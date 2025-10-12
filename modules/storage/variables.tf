variable "resource_group_name" {
  type = string
  default = "CuongDV47-Intern-Devops"
}

variable "location" {
  type = string
  default = "southeastasia"
}

variable "key_vault_config" {
  type = object({
    name                       = string
    sku_name                   = string
    soft_delete_retention_days = number
    purge_protection_enabled   = bool
  })
  default = {
    name                       = "kv-dvcdangcapvippro"
    sku_name                   = "standard"
    soft_delete_retention_days = 7
    purge_protection_enabled   = false
  }
}

variable "container_registry_config" {
  type = object({
    name                          = string
    sku                           = string
    admin_enabled                 = bool
    public_network_access_enabled = bool
  })
  default = {
    name                            = "crdvc"
    sku                             = "Premium"
    admin_enabled                   = false
    public_network_access_enabled   = false
  }
}

variable "storage_account_config" {
  type = object({
    name                          = string
    account_tier                  = string
    account_replication_type      = string
    account_kind                  = string
  })
  default = {
    name                          = "sadvcpoc"
    account_tier                  = "Standard"
    account_replication_type      = "LRS"
    account_kind                  = "BlobStorage"
  }
}

variable "workload_identity_principal_id" {
  type        = string
  description = "The principal ID of the workload identity for Key Vault access policy"
  default     = ""
}

variable "key_vault_private_endpoint" {
  type        = any
  description = "The Key Vault private endpoint resource for dependency ordering"
  default     = null
}

variable "aks_kubelet_identity_object_id" {
  type        = string
  description = "The object ID of the AKS kubelet/agent pool identity for Key Vault access policy"
  default     = ""
}

variable "vm_identity_principal_id" {
  type        = string
  description = "The principal ID of the VM's system assigned managed identity for Key Vault access policy"
  default     = ""
}

variable "acr_repositories" {
  type = map(object({
    name = string
  }))
  description = "Map of ACR repositories to create"
  default = {
    backend = {
      name = "storage-manager-backend"
    }
    frontend = {
      name = "storage-manager-frontend"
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