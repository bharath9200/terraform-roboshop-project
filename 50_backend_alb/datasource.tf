
data "aws_ssm_parameter" "backend_alb_sg_id" {
  name = "/${var.project}/${var.env}/backend_alb_sg"
}

data "aws_ssm_parameter" "private_subnets" {
  name = "/${var.project}/${var.env}/private_subnet_ids"
}


