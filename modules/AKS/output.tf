output "instance_ip_addr_public" {
  value = aws_instance.iap.public_ip
}

# modules/alb/outputs.tf
output "target_group_arns" {
  value = {
    for k, v in aws_lb_target_group.tgs : k => v.arn
  }
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}