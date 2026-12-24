#SSH FOR ALL SECURITY_GROUPS
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  for_each          = toset(var.products)
  security_group_id = data.aws_ssm_parameter.sg_id[each.key].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["bastion"].value
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

#MONGODB FROM CATALOGUE
resource "aws_vpc_security_group_ingress_rule" "mongodb_catalogue" {
  security_group_id = data.aws_ssm_parameter.sg_id["mongodb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["catalogue"].value
  from_port         = 27017
  ip_protocol       = "tcp"
  to_port           = 27017
}

#MONGODB FROM USER
resource "aws_vpc_security_group_ingress_rule" "mongodb_user" {
  security_group_id = data.aws_ssm_parameter.sg_id["mongodb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["user"].value
  from_port         = 27017
  ip_protocol       = "tcp"
  to_port           = 27017
}


#REDIS FROM USER
resource "aws_vpc_security_group_ingress_rule" "redis_user" {
  security_group_id = data.aws_ssm_parameter.sg_id["redis"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["user"].value
  from_port         = 6379
  ip_protocol       = "tcp"
  to_port           = 6379
}

#REDIS FROM CART
resource "aws_vpc_security_group_ingress_rule" "redis_cart" {
  security_group_id = data.aws_ssm_parameter.sg_id["redis"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["cart"].value
  from_port         = 6379
  ip_protocol       = "tcp"
  to_port           = 6379
}


#MYSQL FROM SHIPPING
resource "aws_vpc_security_group_ingress_rule" "mysql_shipping" {
  security_group_id = data.aws_ssm_parameter.sg_id["mysql"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["shipping"].value
  from_port         = 3306
  ip_protocol       = "tcp"
  to_port           = 3306
}


#RABBITMQ FROM PAYMENT
resource "aws_vpc_security_group_ingress_rule" "rabbitmq_payment" {
  security_group_id = data.aws_ssm_parameter.sg_id["rabbitmq"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["payment"].value
  from_port         = 5672
  ip_protocol       = "tcp"
  to_port           = 5672
}


#CATALOGUE FROM CART
resource "aws_vpc_security_group_ingress_rule" "catalogue_cart" {
  security_group_id = data.aws_ssm_parameter.sg_id["catalogue"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["cart"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}

#CATALOGUE FROM BACKEND_ALB
resource "aws_vpc_security_group_ingress_rule" "catalogue_backend_alb" {
  security_group_id = data.aws_ssm_parameter.sg_id["catalogue"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}


#USER FROM PAYMENT
resource "aws_vpc_security_group_ingress_rule" "user_payment" {
  security_group_id = data.aws_ssm_parameter.sg_id["user"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["payment"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}

#USER FROM BACKEND_ALB
resource "aws_vpc_security_group_ingress_rule" "user_backend_alb" {
  security_group_id = data.aws_ssm_parameter.sg_id["user"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}


#CART FROM SHIPPING
resource "aws_vpc_security_group_ingress_rule" "cart_shipping" {
  security_group_id = data.aws_ssm_parameter.sg_id["cart"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["shipping"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}


#CART FROM PAYMENT
resource "aws_vpc_security_group_ingress_rule" "cart_payment" {
  security_group_id = data.aws_ssm_parameter.sg_id["cart"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["payment"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}


#CART FROM BACKEND_ALB
resource "aws_vpc_security_group_ingress_rule" "cart_backend_alb" {
  security_group_id = data.aws_ssm_parameter.sg_id["cart"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}


#SHIPPING FROM BACKEND_ALB
resource "aws_vpc_security_group_ingress_rule" "shipping_backend_alb" {
  security_group_id = data.aws_ssm_parameter.sg_id["shipping"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}


#PAYMENT FROM BACKEND_ALB
resource "aws_vpc_security_group_ingress_rule" "payment_backend_alb" {
  security_group_id = data.aws_ssm_parameter.sg_id["payment"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}

#BACKEND_ALB FROM PAYMENT
resource "aws_vpc_security_group_ingress_rule" "backend_alb_payment" {
  security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["payment"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

#BACKEND_ALB FROM SHIPPING
resource "aws_vpc_security_group_ingress_rule" "backend_alb_shipping" {
  security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["shipping"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

#BACKEND_ALB FROM USER
resource "aws_vpc_security_group_ingress_rule" "backend_alb_user" {
  security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["user"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

#BACKEND_ALB FROM CART
resource "aws_vpc_security_group_ingress_rule" "backend_alb_cart" {
  security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["cart"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

#BACKEND_ALB FROM CATALOGUE
resource "aws_vpc_security_group_ingress_rule" "backend_alb_catalogue" {
  security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["catalogue"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}


#BACKEND_ALB FROM FRONTEND
resource "aws_vpc_security_group_ingress_rule" "backend_alb_frontend" {
  security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["frontend"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

#BACKEND_ALB FROM BASTION
resource "aws_vpc_security_group_ingress_rule" "backend_alb_frontend" {
  security_group_id = data.aws_ssm_parameter.sg_id["backend_alb"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["frontend"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}


#FRONTEND FROM FRONTEND_ALB
resource "aws_vpc_security_group_ingress_rule" "frontend_frontend_alb" {
  security_group_id = data.aws_ssm_parameter.sg_id["frontend"].value
  referenced_security_group_id = data.aws_ssm_parameter.sg_id["frontend_alb"].value
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
}


#FRONTEND_ALB FROM ANYWHERE (HTTP)
resource "aws_vpc_security_group_ingress_rule" "frontend_alb_http" {
  security_group_id = data.aws_ssm_parameter.sg_id["frontend_alb"].value
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
  cidr_ipv4 =  "0.0.0.0/0"
}

#FRONTEND_ALB FROM ANYWHERE (HTTPS)
resource "aws_vpc_security_group_ingress_rule" "frontend_alb_https" {
  security_group_id = data.aws_ssm_parameter.sg_id["frontend_alb"].value
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
  cidr_ipv4 =  "0.0.0.0/0"
}

#BASTION FROM MY_IP
resource "aws_vpc_security_group_ingress_rule" "bastion_my_ip" {
  security_group_id = data.aws_ssm_parameter.sg_id["bastion"].value
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
  cidr_ipv4   = "${chomp(data.http.my_ipv4.response_body)}/32"
}