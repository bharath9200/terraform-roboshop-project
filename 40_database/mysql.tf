#BASTION_INSTANCE PROVISIONING
resource "aws_instance" "mysql" {
  ami                    = local.ami_id
  instance_type          = var.instance_type
  subnet_id              = local.database_subnet
  vpc_security_group_ids = [local.mysql_sg]

  tags = merge(local.tags, {Name = "${local.env_name}-mysql"})

}

resource "terraform_data" "mysql" {
    triggers_replace = [aws_instance.mysql.id]

    connection {
          type = "ssh"
          user = var.username
          password = var.password
          host = aws_instance.mysql.private_ip
        }
    provisioner "file" {
        source = "${path.module}/bootstrap.sh.tftpl"
        destination = "/tmp/bootstrap.sh"
    }

    provisioner "remote-exec" {
        inline = [ "chmod +x /tmp/bootstrap.sh" , "sudo sh /tmp/bootstrap.sh mysql ${var.env}" ]       
    }

    depends_on = [ terraform_data.redis ]
}