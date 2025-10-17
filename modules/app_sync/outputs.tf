output "appsync_api_id" {
  description = "AppSync GraphQL API ID"
  value       = aws_appsync_graphql_api.flashcards_api.id
}

output "graphql_api_url" {
  description = "AppSync GraphQL endpoint URL"
  value       = aws_appsync_graphql_api.flashcards_api.uris["GRAPHQL"]
}

output "graphql_api_key" {
  description = "AppSync API key"
  value       = aws_appsync_api_key.flashcards_api_key.key
}

output "lambda_arn" {
  description = "Lambda ARN"
  value       = aws_lambda_function.user_service.arn
}

output "dynamodb_table_name" {
  description = "DynamoDB table name for users"
  value       = aws_dynamodb_table.users.name
}

output "lambda_exec_role_arn" {
  value       = aws_iam_role.lambda_exec_role.arn
  description = "The ARN of the Lambda IAM role"
}
