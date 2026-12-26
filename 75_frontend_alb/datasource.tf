
data "aws_ssm_parameter" "frontend_alb_sg_id" {
  name = "/${var.project}/${var.env}/frontend_alb_sg"
}

data "aws_ssm_parameter" "public_subnets" {
  name = "/${var.project}/${var.env}/public_subnet_ids"
}

data "aws_ssm_parameter" "aws_certificate_arn" {
  name  = "/${var.project}/${var.env}/aws_acm_certificate_validation.main.certificate_arn"
}

