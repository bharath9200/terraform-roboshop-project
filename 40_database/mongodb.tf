#BASTION_INSTANCE PROVISIONING
resource "aws_instance" "mongodb" {
  ami                    = local.ami_id
  instance_type          = var.instance_type
  subnet_id              = local.database_subnet
  vpc_security_group_ids = [local.mongodb_sg]

  tags = merge(local.tags, {Name = "${local.env_name}-mongodb"})

}

resource "terraform_data" "main" {
    triggers_replace = [aws_instance.mongodb.id]

    connection {
          type = "ssh"
          user = var.username
          password = var.password
          host = aws_instance.mongodb.private_ip
        }
    provisioner "file" {
        source = "${path.module}/bootstrap.sh.tftpl"
        destination = "/tmp/bootstrap.sh"
    }

    provisioner "remote-exec" {
        inline = [ "chmod +x /tmp/bootstrap.sh" , "sudo sh /tmp/bootstrap.sh ${var.component} ${var.env}" ]       
    }
}