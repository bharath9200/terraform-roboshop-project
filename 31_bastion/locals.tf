locals {
  env_name = "${var.project}-${var.env}"
  ami_id   = data.aws_ami.main.id
  tags = {
    Environment = var.env
    Project     = var.project
  }

  bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
  public_subnet = split(",", data.aws_ssm_parameter.public_subnets.value)[0]
}