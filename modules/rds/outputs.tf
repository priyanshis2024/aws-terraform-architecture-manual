# RDS Endpoint (DNS)
output "postgres_endpoint" {
  value       = aws_db_instance.postgresdb.endpoint
  description = "The endpoint address of the RDS PostgreSQL instance"
}

# RDS Port
output "postgres_port" {
  value       = aws_db_instance.postgresdb.port
  description = "The port on which the RDS PostgreSQL instance is listening"
}

# RDS Username
output "postgres_username" {
  value       = aws_db_instance.postgresdb.username
  description = "The master username for the RDS PostgreSQL instance"
}

# RDS DB Instance ARN
output "postgres_arn" {
  value       = aws_db_instance.postgresdb.arn
  description = "The ARN of the RDS PostgreSQL instance"
}

# RDS Multi-AZ
output "postgres_multi_az" {
  value       = aws_db_instance.postgresdb.multi_az
  description = "Whether Multi-AZ is enabled for the RDS instance"
}

# engine
output "engine" {
  value = aws_db_instance.postgresdb.engine
}

# output vpc_security_group_ids {
# value = aws_db_instance.postgresdb.
# }

# RDS DB Identifier
output "postgres_db_identifier" {
  value       = aws_db_instance.postgresdb.id
  description = "The DB instance identifier"
}

output "vpc_security_group_ids" {
  #   value = aws_db_instance.postgresdb.vpc_security_group_ids
  value = var.vpc_security_group_ids
}

output "db_subnet_group_name" {
  value       = var.intra_subnet_group_name
  description = "DB subnet group name for intra subnets"
}
