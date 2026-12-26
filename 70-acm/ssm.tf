resource "aws_ssm_parameter" "aws_certificate_arn" {
  name  = "/${var.project}/${var.env}/aws_acm_certificate_validation.main.certificate_arn"
  type  = "String"
  value = aws_acm_certificate_validation.main.certificate_arn
}