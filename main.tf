module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
}

module "subnets" {
  source = "./modules/subnets"

  vpc_id = module.vpc.vpc_id

  cidr_block = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.3.0/24",
    "10.0.4.0/24"
  ]

  availability_zone = [
    "eu-west-2a",
    "eu-west-2b"
  ]

  subnet_names = [
    "public subnet 1a",
    "public subnet 2b",
    "private subnet 2a",
    "private subnet 2b"
  ]
}

module "networking" {
  source = "./modules/networking"

  vpc_id = module.vpc.vpc_id

  all_traffic = "0.0.0.0/0"

  public_subnets_id = [
    module.subnets.public_subnet1,
    module.subnets.public_subnet2
  ]

  public_subnet1_id = module.subnets.public_subnet1

  private_subnets_id = [
    module.subnets.private_subnet1,
    module.subnets.private_subnet2
  ]
}

module "ec2" {
  source = "./modules/ec2"

  public_subnet2a_id = module.subnets.public_subnet1

  private_subnet2a_id = module.subnets.private_subnet1

  private_subnet2b_id = module.subnets.private_subnet2

  public_subnet2b_id = module.subnets.public_subnet2

  ami = "ami-0224ce6f9504665ee" # ami of ubuntu instance in eu-west-2

  instance_type = "t3.micro"

  key_name = var.key_name

  public_security_group_id = module.securitygroup.public_sg_id

  private_security_group_id = module.securitygroup.private_sg_id

  bastion_security_group_id = module.securitygroup.bastion_security_group_id

}

module "securitygroup" {
  source = "./modules/securitygroups"

  vpc_id = module.vpc.vpc_id

  my_ip = var.my_ip

  all_traffic = "0.0.0.0/0"

  vpc_cidr = module.vpc.vpc_cidr

  public_subnet2a_cidr = "10.0.1.0/24"
}

module "alb" {
  source = "./modules/alb"

  vpc_id = module.vpc.vpc_id
  public_subnet_ids = [
    module.subnets.public_subnet1,
    module.subnets.public_subnet2
  ]

  alb_security_group_id = module.securitygroup.alb_security_group_id

  app_server_ids = [
    module.ec2.app_server_id,
    module.ec2.app_server2_id
  ]
}