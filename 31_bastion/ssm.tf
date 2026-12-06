data "aws_ssm_parameter" "bastion_sg_id" {
  name = "/${var.project}/${var.env}/bastion_sg"
}

data "aws_ssm_parameter" "public_subnets" {
  name = "/${var.project}/${var.env}/public_subnet_ids"
}