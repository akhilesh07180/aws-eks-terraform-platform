output "vpc_id" {
  value = module.vpc.vpc_id
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "external_secrets_irsa_role_arn" {
  value = module.eks.external_secrets_irsa_role_arn
}

output "github_push_role_arn" {
  value = module.ecr_oidc.github_push_role_arn
}

output "ecr_repository_urls" {
  value = module.ecr_oidc.repository_urls
}
