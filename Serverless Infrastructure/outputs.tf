output "lambda_function_name" {
  description = "Lambda function name"
  value       = aws_lambda_function.serverless_function.function_name
}

output "lambda_function_arn" {
  description = "Lambda function ARN"
  value       = aws_lambda_function.serverless_function.arn
}

output "api_invoke_url" {
  description = "API Gateway invoke URL"
  value       = aws_apigatewayv2_stage.default_stage.invoke_url
}
