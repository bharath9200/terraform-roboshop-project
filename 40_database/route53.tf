resource "aws_route53_record" "mongodb" {
  zone_id = var.zone_id
  name    = "${var.project}-${var.env}-mongodb.${var.domain_name}"
  type    = "A"
  ttl     = 5
  records = [aws_instance.mongodb.private_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "mysql" {
  zone_id = var.zone_id
  name    = "${var.project}-${var.env}-mysql.${var.domain_name}"
  type    = "A"
  ttl     = 5
  records = [aws_instance.mysql.private_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "redis" {
  zone_id = var.zone_id
  name    = "${var.project}-${var.env}-redis.${var.domain_name}"
  type    = "A"
  ttl     = 5
  records = [aws_instance.redis.private_ip]
  allow_overwrite = true
}


resource "aws_route53_record" "rabbitmq" {
  zone_id = var.zone_id
  name    = "${var.project}-${var.env}-rabbitmq.${var.domain_name}"
  type    = "A"
  ttl     = 5
  records = [aws_instance.rabbitmq.private_ip]
  allow_overwrite = true
}