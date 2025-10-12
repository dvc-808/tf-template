variable "resource_group_name" {
  type    = string
  default = "CuongDV47-Intern-Devops"
}

variable "location" {
  type    = string
  default = "southeastasia"
}

variable "key_vault_name" {
  type        = string
  description = "Name of the Key Vault"
  default     = "kv-dvcdangcapvippro"
}

variable "acr_name" {
  type        = string
  description = "Name of the Container Registry"
  default     = "crdvc"
}

variable "storage_account_name" {
  type        = string
  description = "Name of the Storage Account"
  default     = "sadvcpoc"
}

variable "acr_repositories" {
  type = map(object({
    name = string
  }))
  description = "Map of ACR repositories"
  default = {
    backend = {
      name = "storage-manager-backend"
    }
    frontend = {
      name = "storage-manager-frontend"
    }
  }
}

