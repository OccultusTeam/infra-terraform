module "ec2" {
  source       = "./modules/ec2"
  project_name = var.project_name
  region       = var.region
  vpc_id       = module.vpc.vpc_id
  vpc_cidr     = module.vpc.vpc_cidr
}

module "vpc" {
  source       = "./modules/vpc"
  project_name = var.project_name
  region       = var.region
}
