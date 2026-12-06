data "aws_ssm_parameter" "database_sg_id" {
  for_each = toset(var.database_instances)
  name = "/${var.project}/${var.env}/${each.key}_sg"
}

data "aws_ssm_parameter" "backend_sg_id" {
  for_each = toset(var.backend_instances)
  name = "/${var.project}/${var.env}/${each.key}_sg"
}

data "aws_ssm_parameter" "frontend_sg_id" {
  for_each = toset(var.frontend_instances)
  name = "/${var.project}/${var.env}/${each.key}_sg"
}

data "aws_ssm_parameter" "bastion_sg_id" {
  for_each = toset(var.bastion_instances)
  name = "/${var.project}/${var.env}/${each.key}_sg"
}


data "aws_ami" "main" {
  most_recent = true

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["973714476881"] # Canonical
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



data "aws_ssm_parameter" "azs" {
  name = "/${var.project}/${var.env}/azs_ids"
}


