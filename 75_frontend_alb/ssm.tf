resource "aws_ssm_parameter" "aws_lb_listener_frontend_https_arn" {
  name  = "/${var.project}/${var.env}/aws_lb_listener_frontend_https_arn"
  type  = "String"
  value = aws_lb_listener.frontend_https.arn
}