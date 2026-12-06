data "aws_ssm_parameter" "sg_id" {
  for_each = toset(var.products)
  name = "/${var.project}/${var.env}/${each.key}_sg"
}

data "http" "my_ipv4" {
  url = "https://api4.ipify.org"
}