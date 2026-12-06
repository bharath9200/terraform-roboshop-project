vpc_cidr             = "10.110.0.0/16"
project              = "Devfolio"
env                  = "dev"
public_subnet_cidr   = ["10.110.1.0/24", "10.110.2.0/24"]
private_subnet_cidr  = ["10.110.11.0/24", "10.110.12.0/24"]
database_subnet_cidr = ["10.110.21.0/24", "10.110.22.0/24"]