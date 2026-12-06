variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "database_instances" {
  type = list(string)
}

variable "backend_instances" {
  type = list(string)
}

variable "frontend_instances" {
  type = list(string)
}

variable "bastion_instances" {
  type = list(string)
}

variable "instance_type" {
  type = string
}

variable "ec2_tags" {
  type = map(string)
  default = {}
}