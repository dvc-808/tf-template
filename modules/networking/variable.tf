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
    inbound_rules = optional(map(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })), {})
    outbound_rules = optional(map(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })), {})
  }))
  default = {
    "app" = {
      name = "app-nsg"
      inbound_rules = {
        "allow_https" = {
          name                       = "Allow-sonarqube-Inbound"
          priority                   = 100
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "9000"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        },
        "allow_http" = {
          name                       = "Allow-HTTP-Inbound"
          priority                   = 110
          direction                  = "Inbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "80"
          source_address_prefix      = "*"
          destination_address_prefix = "*"
        }
      }
      outbound_rules = {}
    },
    "pve" = {
      name = "pve-nsg"
      inbound_rules = {}
      outbound_rules = {}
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