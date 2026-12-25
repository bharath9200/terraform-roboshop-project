locals {
  frontend_alb_sg = data.aws_ssm_parameter.frontend_alb_sg_id.value
  
  public_subnet = split("," , data.aws_ssm_parameter.public_subnets.value)

  env_name = "${var.project}-${var.env}"
  tags = {
    Environment = var.env
    Project     = var.project
  }
}