locals {
  env_name = "${var.project}-${var.env}"
  tags = {
    Project     = var.project
    Enviornment = var.env

  }
}