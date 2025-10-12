variable "resource_group_name" {
  type = string
  default = "CuongDV47-Intern-Devops"
}

variable "location" {
  type    = string
  default = "southeastasia"
}

variable "aks_subnet_id" {
  type        = string
  description = "The subnet ID where AKS node pools will be deployed"
}

variable "workload_identity_config" {
  type = object({
    identity_name             = string
    service_account_name      = string
    service_account_namespace = string
  })
  description = "Configuration for workload identity"
  default = {
    identity_name             = "aks-workload-identity"
    service_account_name      = "workload-sa"
    service_account_namespace = "default"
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
