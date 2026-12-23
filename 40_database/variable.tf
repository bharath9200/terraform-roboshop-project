variable "project" {
  type = string
}

variable "env" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "username" {
  type = string
  default = "ec2-user"
}

variable "password" {
  type = string
  default = "DevOps321"
}

variable "zone_id" {
  type = string
}

variable "domain_name" {
  type = string
}