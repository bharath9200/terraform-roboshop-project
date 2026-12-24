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
  depends_on = [terraform_data.catalogue]
}

resource "aws_ami_from_instance" "catalogue" {
  name               = "${var.project}-${var.env}-catalogue-ami-${aws_instance.catalogue.id}"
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

resource "aws_lb_target_group" "catalogue" {
  name     = "${var.project}-${var.env}-catalogue-tg"
  port     = 8080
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

#Listener rule to send the traffic from BACKEND ALB TO CATALOGUE
resource "aws_lb_listener_rule" "catalogue" {
  listener_arn = local.backend_alb_listener_arn
  priority     = 10

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.catalogue.arn
  }

  condition {
    host_header {
      values = ["catalogue.backend-alb-${var.env}.${var.domain_name}"]
    }
  }
}

#AUTOSCALING GROUP

# resource "aws_autoscaling_group" "catalogue" {
#   availability_zones = local.azs
#   desired_capacity   = 1
#   max_size           = 1
#   min_size           = 1

#   launch_template {
#     id      = aws_launch_template.catalogue.id
#     version = "$Latest"
#   }
# }


resource "aws_autoscaling_group" "catalogue" {
  name                      = "${var.project}-${var.env}-catalogue-asg"
  max_size                  = 1
  min_size                  = 1
  health_check_grace_period = 120
  health_check_type         = "ELB"
  desired_capacity          = 1
  force_delete              = true
  target_group_arns = [aws_lb_target_group.catalogue.arn]

  launch_template {
    id      = aws_launch_template.catalogue.id
     version = "$Latest"
   }
  vpc_zone_identifier       = local.private_subnets


  dynamic "tag" {
    for_each = local.tags
    content {
      key = tag.key
      value = tag.value
      propagate_at_launch = true
    }
  }

  timeouts {
    delete = "15m"
  }
}

#AUTOSCALING POLICY IF THE CPU IS 75% THEN INCREASE THE INSTANCES

resource "aws_autoscaling_policy" "catalogue" {
  name                   = "${var.project}-${var.env}-catalogue-avg-cpu-asg-policy"
  autoscaling_group_name = aws_autoscaling_group.catalogue.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value = 75.0
  }
}

# Delete the configured instance
resource "terraform_data" "catalogue_delete" {
  triggers_replace = [ aws_instance.catalogue.id ]
  provisioner "local-exec" {
    command = "aws ec2 terminate-instances --instance-ids ${aws_instance.catalogue.id}"
  }
    depends_on = [aws_autoscaling_policy.catalogue]
}