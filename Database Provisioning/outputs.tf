output "rds_endpoint" {
  description = "RDS MySQL endpoint"
  value       = aws_db_instance.rds_mysql.endpoint
}

output "rds_arn" {
  description = "RDS ARN"
  value       = aws_db_instance.rds_mysql.arn
}

output "dynamodb_table_name" {
  description = "DynamoDB table name"
  value       = aws_dynamodb_table.app_table.name
}
