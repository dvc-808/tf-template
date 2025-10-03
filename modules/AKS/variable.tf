variable "region" {
  type    = string
  default = "ap-southeast-1"
}

variable "image_id" {
  type = string
}
variable "key_name" {
  type     = string
  nullable = false
}
variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "subnet_id" {
  type = list(string)
}

variable "ec2_security_group_ids" {
  type     = list(string)
  nullable = false
}

variable "name" {
  type = string
}

# modules/alb/variables.tf
variable "domain_name" {
  type        = string
  description = "Base domain name for Route53 records"
}

variable "zone_id" {
  type        = string
  description = "Route53 hosted zone ID"
}

# modules/alb/variables.tf
variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_id" {
  type = string
}

variable "certificate_arn" {
  type = string
  description = "ARN of ACM certificate"
}

variable "target_groups" {
  type = map(object({
    port                = number
    protocol            = string
    health_check_path   = string
    health_check_port   = string
  }))
  default = {
    jenkins = {
      port                = 8080
      protocol            = "HTTP"
      health_check_path   = "/login"
      health_check_port   = "traffic-port"
    }
    sonarqube = {
      port                = 9000
      protocol            = "HTTP" 
      health_check_path   = "/api/system/status"
      health_check_port   = "traffic-port"
    }
    nexus = {
      port                = 8081
      protocol            = "HTTP"
      health_check_path   = "/service/rest/v1/status"
      health_check_port   = "traffic-port"
    }
    keycloak = {
      port                = 8443
      protocol            = "HTTPS"
      health_check_path   = "/auth/realms/master"
      health_check_port   = "traffic-port"
    }
  }
}
