locals {
  mongodb_sg = data.aws_ssm_parameter.mongodb_sg_id.value
  redis_sg = data.aws_ssm_parameter.redis_sg_id.value
  rabbitmq_sg = data.aws_ssm_parameter.rabbitmq_sg_id.value
  mysql_sg = data.aws_ssm_parameter.mysql_sg_id.value
  ami_id = data.aws_ami.main.id
  database_subnet = split("," , data.aws_ssm_parameter.database_subnets.value)[0]

  env_name = "${var.project}-${var.env}"
  tags = {
    Environment = var.env
    Project     = var.project
  }
}