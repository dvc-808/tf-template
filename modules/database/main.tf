resource "aws_security_group" "this" {
  name        = var.sg_name
  description = var.description
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.ipv4_cidr != null ? [ingress.value.ipv4_cidr] : null
      security_groups = ingress.value.refer_sg_id != null ? [ingress.value.refer_sg_id] : null
      description = ingress.value.description
    }
  }

  dynamic "egress" {
    for_each = var.egress_rules
    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.ipv4_cidr != null ? [egress.value.ipv4_cidr] : null
      description = egress.value.description
    }
  }
}

