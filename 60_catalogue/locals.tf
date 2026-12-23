locals {
  catalogue_sg = data.aws_ssm_parameter.catalogue_sg_id.value
  vpc_id = data.aws_ssm_parameter.vpc_id.value
  ami_id = data.aws_ami.main.id
  private_subnet = split("," , data.aws_ssm_parameter.private_subnets.value)[0]

  env_name = "${var.project}-${var.env}"
  tags = {
    Environment = var.env
    Project     = var.project
  }
}