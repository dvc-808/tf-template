variable "resource_group_name" {
  type = string
  default = "CuongDV47-Intern-Devops"
}

variable "location" {
  type    = string
  default = "southeastasia"
}

# variable "vnet_config" {
#   type = object({
#     name          = string
#     address_space = list(string)
#   })
#   default = {
#     name          = "vnet-dev-sea"
#     address_space = ["10.0.0.0/16"]
#   }
# }

# variable "subnets_config" {
#   type = map(object({
#     name             = string
#     address_prefixes = list(string)
#   }))
#   default = {
#     "app" = {
#       name             = "application-subnet"
#       address_prefixes = ["10.0.1.0/24"]
#     },
#     "pve" = {
#       name             = "private-endpoint-subnet"
#       address_prefixes = ["10.0.2.0/24"]
#     }
#   }
# }

# variable "nsgs_config" {
#   type = map(object({
#     name = string
#   }))
#   default = {
#     "app" = {
#       name = "app-nsg"
#     },
#     "pve" = {
#       name = "pve-nsg"
#     }
#   }
# }