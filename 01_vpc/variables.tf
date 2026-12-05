## VPC CIDR NAME 
variable "vpc_cidr" {
  description = "This is a for VPC CIDR"
  type        = string
}

# PROJECT NAME
variable "project" {
  description = "This is a for PROJECT NAME"
  type        = string
}

# ENVIRONMENT NAME
variable "env" {
  description = "This is a for ENVIRONMENT NAME"
  type        = string
}

variable "vpc_tags" {
  description = "This is a for VPC COMMON TAGS"
  type        = map(any)
  default     = {}
}

variable "igw_tags" {
  description = "This is a for INTERNET GATEWAY TAGS"
  type        = map(any)
  default     = {}
}

variable "public_subnet_cidr" {
  description = "This is a for PUBLIC SUBNET CIDR"
  type        = list(string)

}

variable "private_subnet_cidr" {
  description = "This is a for PRIVATE SUBNET CIDR"
  type        = list(string)
}

variable "database_subnet_cidr" {
  description = "This is a for PRIVATE SUBNET CIDR"
  type        = list(string)
}

variable "subnet_tags" {
  description = "This is a for SUBNET TAGS"
  type        = map(any)
  default     = {}
}


variable "natgw_tags" {
  description = "This is a for NAT GATEWAY TAGS"
  type        = map(any)
  default     = {}
}

variable "eip_tags" {
  description = "This is a for ELASTIC IP TAGS"
  type        = map(any)
  default     = {}
}