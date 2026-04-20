module "vpc" {
  source         = "../../modules/vpc"
  cidr           = "10.0.0.0/16"
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
}

module "alb" {
  source  = "../../modules/alb"
  vpc_id  = module.vpc.vpc_id
  subnets = module.vpc.subnets
}

module "autoscaling" {
  source           = "../../modules/autoscaling"
  subnets          = module.vpc.subnets
  ami              = var.ami
  instance_type    = var.instance_type
  key_name         = var.key_name
  target_group_arn = module.alb.target_group_arn
}