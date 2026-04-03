module "vpc" {
  source     = "../../modules/vpc"
  cidr_block = var.vpc_cidr
}

module "subnet" {
  source     = "../../modules/subnet"
  vpc_id     = module.vpc.vpc_id
  cidr_block = var.public_subnet_cidr
}

module "security_group" {
  source = "../../modules/security-group"
  vpc_id = module.vpc.vpc_id
  my_ip  = var.my_ip
}

module "ec2" {
  source    = "../../modules/ec2"
  ami_id = var.ami_id
  subnet_id = module.subnet.subnet_id
  sg_id     = module.security_group.sg_id
}