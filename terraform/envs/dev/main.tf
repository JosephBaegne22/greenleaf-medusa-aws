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
module "storage" {
  source = "../../modules/storage"

  project_name = "greenleaf"
  environment  = "dev"
}

module "iam" {
  source = "../../modules/iam"
  
  project_name         = "greenleaf"
  s3_medusa_policy_arn = module.storage.s3_policy_arn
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

  project_name          = "greenleaf"
  private_subnet_ids    = module.network.private_subnet_ids
  app_sg_id             = module.security.app_sg_id
  instance_profile_name = module.iam.instance_profile_name
  target_group_arn      = module.alb.target_group_arn
  instance_type         = "t3.micro"
}

module "data" {
  source = "../../modules/data"

  project_name        = "greenleaf"
  private_subnet_ids  = module.network.private_subnet_ids

  db_sg_id            = module.security.db_sg_id
  redis_sg_id         = module.security.redis_sg_id

  db_username         = var.db_username
  db_password         = var.db_password
}

module "monitoring" {
  source = "../../modules/monitoring"

  project_name     = "greenleaf"
  alb_arn          = module.alb.alb_arn
  target_group_arn = module.alb.target_group_arn
  asg_name         = module.compute.asg_name
  rds_instance_id  = module.data.db_instance_id
  aws_region       = "eu-west-1"
}