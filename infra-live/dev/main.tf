
provider "aws" {
  region = "ap-south-1"
}

module "vpc" {
  source = "../../infra-modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  public_subnet_cidr = "10.0.1.0/24"
  az = "ap-south-1a"
}

module "ec2" {
  source = "../../infra-modules/ec2"
  ami = "ami-0dee22c13ea7a9a67"
  instance_type = "t2.micro"
  subnet_id = module.vpc.public_subnet_id
}
