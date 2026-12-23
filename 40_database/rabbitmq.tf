#BASTION_INSTANCE PROVISIONING
resource "aws_instance" "rabbitmq" {
  ami                    = local.ami_id
  instance_type          = var.instance_type
  subnet_id              = local.database_subnet
  vpc_security_group_ids = [local.rabbitmq_sg]

  tags = merge(local.tags, {Name = "${local.env_name}-rabbitmq"})

}

resource "terraform_data" "rabbitmq" {
    triggers_replace = [aws_instance.rabbitmq.id]

    connection {
          type = "ssh"
          user = var.username
          password = var.password
          host = aws_instance.rabbitmq.private_ip
        }
    provisioner "file" {
        source = "${path.module}/bootstrap.sh.tftpl"
        destination = "/tmp/bootstrap.sh"
    }

    provisioner "remote-exec" {
        inline = [ "chmod +x /tmp/bootstrap.sh" , "sudo sh /tmp/bootstrap.sh rabbitmq ${var.env} " ]       
    }

    depends_on = [ terraform_data.mysql ]
}