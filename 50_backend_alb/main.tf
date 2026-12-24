resource "aws_lb" "backend" {
  name               = "${local.env_name}-backend-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [local.backend_alb_sg]
  subnets            = local.private_subnet

  enable_deletion_protection = false #In production make sure to use true

  tags = merge(local.tags, {Name = "${local.env_name}-backend-alb"})
}



resource "aws_lb_listener" "backend" {
  load_balancer_arn = aws_lb.backend.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/html"
      message_body = "<h1>Hello Bharath, Iam a Backend load balancer</h1>"
      status_code  = "200"
    }
  }
}


resource "aws_route53_record" "main" {
  zone_id = var.zone_id
  name    = "*.backend-alb-${var.env}.${var.domain_name}"
  type    = "A"
  ttl = 5

  alias {
    name                   = aws_lb.backend.dns_name
    zone_id                = aws_lb.backend.zone_id
    evaluate_target_health = true
  }
  allow_overwrite = true
}


