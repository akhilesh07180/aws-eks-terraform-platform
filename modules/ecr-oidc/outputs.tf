output "repository_urls" {
  value = { for k, v in aws_ecr_repository.this : k => v.repository_url }
}

output "github_push_role_arn" {
  value = aws_iam_role.github_actions_ecr_push.arn
}
