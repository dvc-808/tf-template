variable "resource_group_name" {
  type    = string
  default = "CuongDV47-Intern-Devops"
}

variable "location" {
  type    = string
  default = "southeastasia"
}

variable "sonarqube_managed_image_name" {
  type        = string
  description = "Name of the managed image for SonarQube VM"
  default     = "vm-az-sonarqube-image-lastest"
}

