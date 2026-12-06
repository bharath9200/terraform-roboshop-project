resource "aws_ssm_parameter" "vpc_id" {
  name  = "/${var.project}/${var.env}/vpc_id"
  type  = "String"
  value = aws_vpc.main.id
}

resource "aws_ssm_parameter" "public_subnets" {
  name  = "/${var.project}/${var.env}/public_subnet_ids"
  type  = "StringList"
  value = join(",", values(aws_subnet.public)[*].id)
}

resource "aws_ssm_parameter" "private_subnets" {
  name  = "/${var.project}/${var.env}/private_subnet_ids"
  type  = "StringList"
  value = join(",", values(aws_subnet.private)[*].id)
}

resource "aws_ssm_parameter" "database_subnets" {
  name  = "/${var.project}/${var.env}/database_subnet_ids"
  type  = "StringList"
  value = join(",", values(aws_subnet.database)[*].id)
}


resource "aws_ssm_parameter" "azs" {
  name  = "/${var.project}/${var.env}/azs_ids"
  type  = "StringList"
  value = join(",", local.azs)
}