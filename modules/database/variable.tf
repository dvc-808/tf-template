variable "sg_name" {
  type = string
}

variable "description" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "ingress_rules" {
  type = list(object({
    description   = string
    from_port     = number
    to_port       = number
    protocol      = string
    ipv4_cidr     = optional(string)
    refer_sg_id   = optional(string)
  }))
}

variable "egress_rules" {
  type = list(object({
    description   = string
    from_port     = number
    to_port       = number
    protocol      = string
    ipv4_cidr     = optional(string)
  }))
}
