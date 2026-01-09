provider "aws" {
  region = "eu-west-1"
}

module "network" {
  source = "../../modules/network"

  project_name    = "greenleaf"
  vpc_cidr        = "10.0.0.0/16"
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]
  azs             = ["eu-west-1a", "eu-west-1b"]
}
module "security" {
  source = "../../modules/security"

  project_name = "greenleaf"
  vpc_id       = module.network.vpc_id
}
module "iam" {
  source = "../../modules/iam"
  project_name = "greenleaf"
}
module "alb" {
  source = "../../modules/alb"

  project_name      = "greenleaf"
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  alb_sg_id         = module.security.alb_sg_id
}
module "compute" {
  source = "../../modules/compute"

  project_name            = "greenleaf"
  vpc_id                  = module.network.vpc_id
  private_subnet_ids      = module.network.private_subnet_ids
  app_sg_id               = module.security.app_sg_id
  instance_profile_name   = module.iam.instance_profile_name
  target_group_arn        = module.alb.target_group_arn
  instance_type           = "t3.micro"
}

