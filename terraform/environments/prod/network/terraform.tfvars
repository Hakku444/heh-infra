project = "heh"
env     = "prod"
region  = "us-east-1"

vpc_cidr             = "10.30.0.0/16"
azs                  = ["us-east-1a", "us-east-1b"]
public_subnet_cidrs  = ["10.30.101.0/24", "10.30.102.0/24"]
private_subnet_cidrs = ["10.30.1.0/24", "10.30.2.0/24"]
single_nat_gateway   = false
