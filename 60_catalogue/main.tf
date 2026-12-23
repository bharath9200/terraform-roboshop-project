#CATALOGUE_INSTANCE PROVISIONING
resource "aws_instance" "catalogue" {
  ami                    = local.ami_id
  instance_type          = var.instance_type
  subnet_id              = local.private_subnet
  vpc_security_group_ids = [local.catalogue_sg]

  tags = merge(local.tags, {Name = "${local.env_name}-catalogue"})

}


resource "terraform_data" "catalogue" {
    triggers_replace = [aws_instance.catalogue.id]

    connection {
          type = "ssh"
          user = var.user_name
          password = var.password
          host = aws_instance.catalogue.private_ip
        }
    provisioner "file" {
        source = "${path.module}/bootstrap.sh.tftpl"
        destination = "/tmp/bootstrap.sh"
    }
    provisioner "remote-exec" {
        inline = [ "chmod +x /tmp/bootstrap.sh" , "sudo sh /tmp/bootstrap.sh catalogue ${var.env}" ]       
    }
}

resource "aws_ec2_instance_state" "catalogue" {
  instance_id = aws_instance.catalogue.id
  state       = "stopped"
  depends_on = [terraform_data.main]
}

resource "aws_ami_from_instance" "catalogue" {
  name               = "${var.project}-${var.env}-catalogue-ami"
  source_instance_id = aws_instance.catalogue.id
  depends_on = [aws_ec2_instance_state.catalogue]
}

resource "aws_launch_template" "catalogue" {
  name = "${var.project}-${var.env}-catalogue-lt"

  image_id = aws_ami_from_instance.catalogue.id
  update_default_version = true
  instance_initiated_shutdown_behavior = "terminate"

  instance_type = "t3.micro"

  vpc_security_group_ids = [local.catalogue_sg]
}

resource "aws_lb_target_group" "test" {
  name     = "${var.project}-${var.env}-catalogue-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = local.vpc_id
  deregistration_delay = 10

  health_check {
    
    healthy_threshold = 2
    interval = 10
    matcher = "200-299"
    path = "/health"
    port = 8080
    protocol = "HTTP"
    timeout = 5
    unhealthy_threshold = 2
  }
}

