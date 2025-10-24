output "repository_uri" {
  description = "URI of the ECR repository"
  value       = aws_ecr_repository.app_repo.repository_url
}

output "repository_arn" {
  description = "ARN of the ECR repository"
  value       = aws_ecr_repository.app_repo.arn
}
