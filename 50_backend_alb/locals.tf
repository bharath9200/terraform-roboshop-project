locals {
  backend_alb_sg = data.aws_ssm_parameter.backend_alb_sg_id.value
  ami_id = data.aws_ami.main.id
  private_subnet = split("," , data.aws_ssm_parameter.private_subnets.value)

  env_name = "${var.project}-${var.env}"
  tags = {
    Environment = var.env
    Project     = var.project
  }
}