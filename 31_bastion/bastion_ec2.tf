#BASTION_INSTANCE PROVISIONING
resource "aws_instance" "bastion" {
  ami                    = local.ami_id
  instance_type          = var.instance_type
  subnet_id              = local.public_subnet
  vpc_security_group_ids = [local.bastion_sg_id]
  iam_instance_profile   = aws_iam_instance_profile.bastion.name

  tags = merge(local.tags, {Name = "${local.env_name}-bastion"})

  user_data = templatefile("${path.module}/bootstrap.sh.tftpl", {
  partition_number = 4
  disk_size = 20
})

  root_block_device {
    volume_size           = 40    # Increase from the AMI default (e.g., 8 GiB) to 30 GiB
    volume_type           = "gp3" # Recommended over gp2 for better baseline performance
    delete_on_termination = true
    encrypted             = true
  }

}