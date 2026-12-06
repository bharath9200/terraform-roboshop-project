resource "aws_security_group" "main" {
  for_each    = toset(var.products)
  name        = each.key
  description = "Allow TLS outbound traffic from ${replace(each.key, "_","-")}"
  vpc_id      = data.aws_ssm_parameter.vpc_id.value
  tags = merge(local.tags, {Name = "${replace(each.value,"_","-")}-sg"})
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  for_each          = aws_security_group.main
  security_group_id = each.value.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  for_each          = aws_security_group.main
  security_group_id = each.value.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
