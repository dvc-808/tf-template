resource "aws_instance" "iap" {
  ami                    = var.image_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = [var.subnet_id[0]]
  vpc_security_group_ids = var.ec2_security_group_ids
  tags = {
    Name = "Instance-${var.name}"
  }
}
data "aws_acm_certificate" "domain_cert" {
  domain      = "*.${var.domain_name}"
  statuses    = ["ISSUED"]
  most_recent = true
}

data "aws_route53_zone" "selected" {
  name         = var.domain_name
  private_zone = false
}

# modules/alb/main.tf
resource "aws_lb" "main" {
  name               = "devops-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.security_group_id]
  subnets           = [var.subnet_id[0], var.subnet_id[1]]
  zone_id           = data.aws_route53_zone.selected.zone_id
  enable_deletion_protection = false

  tags = {
    Name = "devops-alb"
  }
}

resource "aws_lb_target_group" "tgs" {
  for_each = var.target_groups

  name     = each.key
  port     = each.value.port
  protocol = each.value.protocol
  vpc_id   = var.vpc_id

  health_check {
    enabled             = true
    path                = each.value.health_check_path
    port                = each.value.health_check_port
    healthy_threshold   = 3
    unhealthy_threshold = 3
    timeout             = 5
    interval            = 30
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = "443"
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.main.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = var.certificate_arn

  default_action {
    type = "fixed-response"
    
    fixed_response {
      content_type = "text/plain"
      message_body = "Invalid hostname"
      status_code  = "400"
    }
  }
}

resource "aws_lb_listener_rule" "jenkins" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 100

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tgs["jenkins"].arn
  }

  condition {
    host_header {
      values = ["jenkins.knagzaoh.shop"]
    }
  }
}

resource "aws_lb_listener_rule" "sonarqube" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 200

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tgs["sonarqube"].arn
  }

  condition {
    host_header {
      values = ["sonar.knagzaoh.shop"]
    }
  }
}

resource "aws_lb_listener_rule" "nexus" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 300

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tgs["nexus"].arn
  }

  condition {
    host_header {
      values = ["nexus.knagzaoh.shop"]
    }
  }
}

resource "aws_lb_listener_rule" "keycloak" {
  listener_arn = aws_lb_listener.https.arn
  priority     = 400

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tgs["keycloak"].arn
  }

  condition {
    host_header {
      values = ["keycloak.knagzaoh.shop"]
    }
  }
}

resource "aws_lb_target_group_attachment" "attachments" {
  for_each = var.target_groups

  target_group_arn = aws_lb_target_group.tgs[each.key].arn
  target_id        = aws_instance.iap.id
  port             = each.value.port
}

# modules/alb/route53.tf
resource "aws_route53_record" "services" {
  for_each = {
    jenkins   = "jenkins"
    sonarqube = "sonar"
    nexus     = "nexus"
    keycloak  = "keycloak"
  }

  zone_id = var.zone_id
  name    = "${each.value}.${var.domain_name}"
  type    = "A"

  alias {
    name                   = aws_lb.main.dns_name
    zone_id               = aws_lb.main.zone_id
    evaluate_target_health = true
  }
}
