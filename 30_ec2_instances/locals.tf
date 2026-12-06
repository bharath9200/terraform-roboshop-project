locals {
    database_sg_ids = { for i, index in var.database_instances : index => data.aws_ssm_parameter.database_sg_id[index].value}
}

locals {
    backend_sg_ids = { for i, index in var.backend_instances : index => data.aws_ssm_parameter.backend_sg_id[index].value}
}

locals {
    frontend_sg_ids = { for i, index in var.frontend_instances : index => data.aws_ssm_parameter.frontend_sg_id[index].value}
}

locals {
    bastion_sg_ids = { for i, index in var.bastion_instances : index => data.aws_ssm_parameter.bastion_sg_id[index].value}
}


locals {
  database_subnet_ids = split(",", data.aws_ssm_parameter.database_subnets.value)
}

locals {
  private_subnet_ids = split(",", data.aws_ssm_parameter.private_subnets.value)
}

locals {
  public_subnet_ids = split(",", data.aws_ssm_parameter.public_subnets.value)
}

locals {
    ec2_tags = {
    Project = var.project
    Environment = var.env
    }
}


locals {
  azs_ids = split(",", data.aws_ssm_parameter.azs.value)
}