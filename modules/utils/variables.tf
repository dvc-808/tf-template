variable "resource_group_name" {
  type        = string
  description = "The name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region location"
}

variable "application_subnet_id" {
  type        = string
  description = "The ID of the application subnet for VMs"
}

variable "vnet_id" {
  type        = string
  description = "The ID of the Virtual Network"
}

variable "vms_config" {
  type = map(object({
    name               = string
    vm_size            = string
    image_type         = string # "marketplace" or "managed_image"
    managed_image_id   = optional(string, "")
    assign_public_ip   = optional(bool, false)
    enable_trusted_launch = optional(bool, false)
    is_specialized_image  = optional(bool, false) # Set to true for specialized images
    image_reference = optional(object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    }), null)
  }))
  description = "Configuration for all VMs"
  
}

variable "nat_gateway_config" {
  type = object({
    name           = string
    public_ip_name = string
  })
  description = "Configuration for NAT Gateway"
  default = {
    name           = "nat-gateway-az-sea-001"
    public_ip_name = "pip-nat-gateway"
  }
}

variable "vm_nsg_config" {
  type = object({
    name = string
    rules = map(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  })
  description = "Configuration for VM Network Security Group and rules"
  default = {
    name = "nsg-vm-utils"
    rules = {
      "http" = {
        name                       = "Allow-HTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
      "https" = {
        name                       = "Allow-HTTPS"
        priority                   = 120
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
      "sonarqube" = {
        name                       = "Allow-SonarQube"
        priority                   = 130
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "9000"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}

variable "sonarqube_managed_image_name" {
  type        = string
  description = "Name of the managed image for SonarQube VM"
  default     = "vm-az-sonarqube-image-lastest"
}


variable "vm_admin_username" {
  type        = string
  description = "Admin username for VMs"
  default     = "voyeu"
}

variable "vm_admin_password" {
  type        = string
  description = "Admin password for VMs"
  default = "Cuong2003@123"
  sensitive   = true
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

