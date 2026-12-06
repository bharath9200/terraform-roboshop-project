data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project}/${var.env}/vpc_id"
}


data "aws_ssm_parameter" "public_subnets" {
  name = "/${var.project}/${var.env}/public_subnet_ids"
}

data "aws_ssm_parameter" "private_subnets" {
  name = "/${var.project}/${var.env}/private_subnet_ids"
}

data "aws_ssm_parameter" "database_subnets" {
  name = "/${var.project}/${var.env}/database_subnet_ids"
}