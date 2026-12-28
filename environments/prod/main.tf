module "vpc" {
  source       = "../../modules/vpc"
  name         = var.project_name
  cluster_name = var.cluster_name
  vpc_cidr     = var.vpc_cidr
  azs          = var.azs
}

module "ecr_oidc" {
  source               = "../../modules/ecr-oidc"
  name                 = var.project_name
  github_owner         = var.github_owner
  allowed_github_repos = var.allowed_github_repos
  repositories         = var.ecr_repositories
}

module "eks" {
  source             = "../../modules/eks"
  cluster_name       = var.cluster_name
  kubernetes_version = var.kubernetes_version
  aws_region         = var.aws_region
  private_subnet_ids = module.vpc.private_subnet_ids
  capacity_type      = var.capacity_type
  instance_types     = var.instance_types
  desired_size       = var.desired_size
  min_size           = var.min_size
  max_size           = var.max_size
}
