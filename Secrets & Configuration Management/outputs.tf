output "secret_arn" {
  description = "ARN of the secret"
  value       = aws_secretsmanager_secret.app_secret.arn
}

output "secret_name" {
  description = "Name of the secret"
  value       = aws_secretsmanager_secret.app_secret.name
}

output "iam_role_name" {
  description = "IAM role with access to secret"
  value       = aws_iam_role.app_role.name
}
