resource "aws_ssm_parameter" "mongodb_sg" {
  name  = "/${var.project}/${var.env}/mongodb_sg"
  type  = "String"
  value = aws_security_group.main["mongodb"].id
}
resource "aws_ssm_parameter" "redis_sg" {
  name  = "/${var.project}/${var.env}/redis_sg"
  type  = "String"
  value = aws_security_group.main["redis"].id
}
resource "aws_ssm_parameter" "mysql_sg" {
  name  = "/${var.project}/${var.env}/mysql_sg"
  type  = "String"
  value = aws_security_group.main["mysql"].id
}
resource "aws_ssm_parameter" "rabbitmq_sg" {
  name  = "/${var.project}/${var.env}/rabbitmq_sg"
  type  = "String"
  value = aws_security_group.main["rabbitmq"].id
}
resource "aws_ssm_parameter" "catalogue_sg" {
  name  = "/${var.project}/${var.env}/catalogue_sg"
  type  = "String"
  value = aws_security_group.main["catalogue"].id
}
resource "aws_ssm_parameter" "user_sg" {
  name  = "/${var.project}/${var.env}/user_sg"
  type  = "String"
  value = aws_security_group.main["user"].id
}
resource "aws_ssm_parameter" "payment_sg" {
  name  = "/${var.project}/${var.env}/payment_sg"
  type  = "String"
  value = aws_security_group.main["payment"].id
}
resource "aws_ssm_parameter" "shipping_sg" {
  name  = "/${var.project}/${var.env}/shipping_sg"
  type  = "String"
  value = aws_security_group.main["shipping"].id
}
resource "aws_ssm_parameter" "backend_alb_sg" {
  name  = "/${var.project}/${var.env}/backend_alb_sg"
  type  = "String"
  value = aws_security_group.main["backend_alb"].id
}

resource "aws_ssm_parameter" "frontend_sg" {
  name  = "/${var.project}/${var.env}/frontend_sg"
  type  = "String"
  value = aws_security_group.main["frontend"].id
}

resource "aws_ssm_parameter" "bastion_sg" {
  name  = "/${var.project}/${var.env}/bastion_sg"
  type  = "String"
  value = aws_security_group.main["bastion"].id
}

resource "aws_ssm_parameter" "vpn_sg" {
  name  = "/${var.project}/${var.env}/vpn_sg"
  type  = "String"
  value = aws_security_group.main["vpn"].id
}

resource "aws_ssm_parameter" "cart_sg" {
  name  = "/${var.project}/${var.env}/cart_sg"
  type  = "String"
  value = aws_security_group.main["cart"].id
}


resource "aws_ssm_parameter" "frontend_alb_sg" {
  name  = "/${var.project}/${var.env}/frontend_alb_sg"
  type  = "String"
  value = aws_security_group.main["frontend_alb"].id
}