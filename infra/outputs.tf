# UI - Hosting
output "bucket_object_url" {
  value = module.ui-cloudfront.bucket_object_url
}
output "website_url" {
  value = module.ui-cloudfront.cloudfront_url
}

# s3 
output "bucket_domain_name" {
  value = module.s3.bucket_domain_name
}

output "bucket_id" {
  value = module.s3.bucket_id
}

output "bucket_arn" {
  value = module.s3.bucket_arn
}

output "bucket_name" {
  value = module.s3.bucket_name
}

# VPC Outputs
output "vpc_id" {
  description = "VPC ID"
  value       = module.bastion_host.vpc_id
}

output "public_subnets" {
  description = "List of public subnet IDs"
  value       = module.bastion_host.public_subnets
}

output "private_subnets" {
  description = "List of private subnet IDs"
  value       = module.bastion_host.private_subnets
}

output "intra_subnets" {
  description = "List of intra subnets"
  value       = module.bastion_host.intra_subnets
}

output "lambda_sg_id" {
  description = "Security group ID for Lambda"
  value       = module.bastion_host.lambda_sg_id
}

output internet_gateway_id {
  value       = module.bastion_host.internet_gateway_id
  description = "Internet Gateway ID"
}

output "nat_gateway_ids" {
  value       = module.bastion_host.nat_gateway_ids
  description = "NAT Gateway IDs"
}
 
# Bastion host outputs
output bastion_public_ip {
  value = module.bastion_host.bastion_public_ip
  description = "Public IP of the bastion host"
}

output bastion_ssh_command {
  value = module.bastion_host.bastion_ssh_command
  description = "Command to SSH into the bastion host"
}

# AppSync + Lambda Outputs
output "appsync_api_id" {
  description = "AppSync GraphQL API ID"
  value       = module.appsync_lambda.appsync_api_id
}

output "graphql_url" {
  value = module.appsync_lambda.graphql_api_url
}

output "lambda_arn" {
  description = "Lambda ARN"
  value       = module.appsync_lambda.lambda_arn
}

output "dynamodb_table_name" {
  description = "DynamoDB table name for users"
  value       = module.appsync_lambda.dynamodb_table_name
}

output "graphql_key" {
  value     = module.appsync_lambda.graphql_api_key
  sensitive = true
}


# EC2- backend
output "app_server_public_ip" {
  value       = module.ec2.app_server_public_ip
  description = "Public IP of the EC2 app server (empty if no public IP assigned)"
}

output "app_server_private_ip" {
  value       = module.ec2.app_server_private_ip
  description = "Private IP of the EC2 app server"
}

output "app_server_sg_id" {
  value       = module.ec2.app_server_sg_id
  description = "Security group ID assigned to the EC2 app server"
}

output "app_server_key_name" {
  value       = module.ec2.app_server_key_name
  description = "Key pair name used for the EC2 app server"
}

output "app_server_ssh_command" {
  value       = module.ec2.app_server_ssh_command
  description = "Command to SSH into the EC2 app server"
}

output "app_server_url" {
  value       = module.ec2.app_server_url
  description = "URL to access the FastAPI app on the EC2 instance"
}

# RDS
output "postgres_endpoint" {
  value       = module.rds.postgres_endpoint
  description = "The endpoint address of the RDS PostgreSQL instance"
}

output "postgres_port" {
  value       = module.rds.postgres_port
  description = "The port on which the RDS PostgreSQL instance is listening"
}

output "postgres_username" {
  value       = module.rds.postgres_username
  description = "The master username for the RDS PostgreSQL instance"
}

output "postgres_arn" {
  value       = module.rds.postgres_arn
  description = "The ARN of the RDS PostgreSQL instance"
}

output "postgres_multi_az" {
  value       = module.rds.postgres_multi_az
  description = "Whether Multi-AZ is enabled for the RDS instance"
}

output "postgres_db_identifier" {
  value       = module.rds.postgres_db_identifier
  description = "The DB instance identifier"
}

output "intra_subnet_group_name" {
  value       = module.rds.db_subnet_group_name
  description = "Intra subnet group name"
}

output "vpc_security_group_ids" {
  value       = module.rds.vpc_security_group_ids
  description = "VPC security group ids"
}

# SNS
output "sns_topic_arn" {
  value = module.sns.sns_topic_arn
}

output "sns_topic_id" {
  value = module.sns.sns_topic_id
}

# cloudtrail
output "cloudtrail_arn" {
  value = module.cloudtrail.cloudtrail_arn
}
 
output s3_bucket_name {
    value = module.cloudtrail.s3_bucket_name
}

# cloudwatch
output "log_group_arn" {
  value = module.cloudwatch_cloudtrail.log_group_arn
}

output "role_arn" {
  value = module.cloudwatch_cloudtrail.role_arn
}

output "role_name" {
  value = module.cloudwatch_cloudtrail.role_name
}

output "log_group_name" {
  value = module.cloudwatch_cloudtrail.log_group_name
}

output "policy_name" {
  value = module.cloudwatch_cloudtrail.policy_name
}

# ALB 
output "alb_arn" {
  value = module.alb.alb_arn
}

output "target_group_arn" {
  value = module.alb.target_group_arn
}

# ECS
output "ecs_cluster_id" {
  value = module.ecs.ecs_cluster_id
}

output "autoscaling_group_id" {
  value = module.ecs.autoscaling_group_id
}

output "ecs_task_definition_arn" {
  value = module.ecs.ecs_task_definition_arn
}

output "ecs_service_name" {
  value = module.ecs.ecs_service_name
}