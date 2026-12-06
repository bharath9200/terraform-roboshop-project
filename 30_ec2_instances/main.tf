#DATABASE INSTANCES
resource "aws_instance" "database" {
  for_each = toset(var.database_instances)
  ami           = data.aws_ami.main.id
  instance_type = var.instance_type
  subnet_id     = local.database_subnet_ids[0]
  security_groups = local.database_sg_ids["each.value"]

  tags = merge (local.ec2_tags, { Name = each.key  })
}

#BACKEND INSTANCES
resource "aws_instance" "backend" {
  for_each = toset(var.backend_instances)
  ami           = data.aws_ami.main.id
  instance_type = var.instance_type
  subnet_id     = local.private_subnet_ids[0]
  security_groups = local.backend_sg_ids["each.value"]

  tags = merge (local.ec2_tags, { Name = each.key  })
}


#BACKEND INSTANCES
resource "aws_instance" "frontend" {
  for_each = toset(var.frontend_instances)
  ami           = data.aws_ami.main.id
  instance_type = var.instance_type
  subnet_id     = local.public_subnet_ids[0]
  security_groups = local.frontend_sg_ids["each.value"]

  tags = merge (local.ec2_tags, { Name = each.key  })
}

#BASTION HOST
resource "aws_instance" "bastion" {
  for_each = toset(var.bastion_instances)
  ami           = data.aws_ami.main.id
  instance_type = var.instance_type
  subnet_id     = local.public_subnet_ids[0]
  security_groups = local.bastion_sg_ids[each.key].value

  tags = merge (local.ec2_tags, { Name = each.key  })
}

resource "aws_volume_attachment" "bastion_attachment" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.bastion_ebs.id
  instance_id = aws_instance.bastion["bastion"].id
}

resource "aws_ebs_volume" "bastion_ebs" {
  availability_zone = local.azs_ids[0]
  size              = 30
}
