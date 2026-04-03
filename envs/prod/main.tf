module "vpc" {
  source     = "../../modules/vpc"
  cidr_block = var.vpc_cidr
}

module "public_subnet" {
  source            = "../../modules/subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = var.public_subnet_cidr
  availability_zone = var.availability_zone
  is_public         = true
}

module "private_subnet" {
  source            = "../../modules/subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.availability_zone
  is_public         = false
}

module "networking" {
  source           = "../../modules/networking"
  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.public_subnet.subnet_id
}

module "routes" {
  source            = "../../modules/routes"
  vpc_id            = module.vpc.vpc_id
  igw_id            = module.networking.igw_id
  nat_id            = module.networking.nat_id
  public_subnet_id  = module.public_subnet.subnet_id
  private_subnet_id = module.private_subnet.subnet_id
}

module "alb" {
  source           = "../../modules/alb"
  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.public_subnet.subnet_id
}

module "security_group" {
  source    = "../../modules/security-group"
  vpc_id    = module.vpc.vpc_id
  alb_sg_id = module.alb.alb_sg_id
}

module "ec2" {
  source    = "../../modules/ec2"
  ami_id    = var.ami_id
  subnet_id = module.private_subnet.subnet_id
  sg_id     = module.security_group.sg_id
}

# --- Attach EC2 to ALB Target Group ---
resource "aws_lb_target_group_attachment" "ec2" {
  target_group_arn = module.alb.target_group_arn
  target_id        = module.ec2.instance_id
  port             = 80
}
