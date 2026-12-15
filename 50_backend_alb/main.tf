resource "aws_lb" "backend" {
  name               = "${local.env_name}-backend-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.backend_alb_sg.id]
  subnets            = local.private_subnet

  enable_deletion_protection = false #In production make sure to use true

  tags = merge(local.tags, {Name = "${local.env_name}-backend-alb"})
}



resource "aws_lb" "front_end" {
  # ...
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

