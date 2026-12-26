resource "aws_lb" "frontend" {
  name               = "${local.env_name}-frontend-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [local.frontend_alb_sg]
  subnets            = local.public_subnet

  enable_deletion_protection = false #In production make sure to use true

  tags = merge(local.tags, {Name = "${local.env_name}-frontend-alb"})
}



# resource "aws_lb_listener" "frontend" {
#   load_balancer_arn = aws_lb.frontend.arn
#   port              = "80"
#   protocol          = "HTTP"

#   default_action {
#     type = "fixed-response"

#     fixed_response {
#       content_type = "text/html"
#       message_body = "<h1>Hello Bharath, Iam a frontend load balancer</h1>"
#       status_code  = "200"
#     }
#   }
# }

resource "aws_lb_listener" "frontend_https" {
  load_balancer_arn = aws_lb.front_end.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = local.aws_certificate_arn

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/html"
      message_body = "<h1>Hello Bharath, Iam a frontend load balancer</h1>"
      status_code  = "200"
    }
  }
}


resource "aws_route53_record" "frontend" {
  zone_id = var.zone_id
  name    = "${var.domain_name}"
  type    = "A"

  alias {
    name                   = aws_lb.frontend.dns_name
    zone_id                = aws_lb.frontend.zone_id
    evaluate_target_health = true
  }
  allow_overwrite = true
}


