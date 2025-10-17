variable "env" {
  description = "The environment for the RDS"
  type        = string
}

variable "intra_subnet_group_name" {
  description = "Intra subnet group name"
  type        = string
}

variable "vpc_security_group_ids" {
  description = "VPC security group id"
  type        = list(string)
}

variable "db_username" {
  description = "Username for the RDS instance"
  type        = string
}

variable "db_password" {
  description = "Password for the RDS instance"
  type        = string
}

variable "db_name" {
  description = "Database name for the RDS instance"
  type        = string
}

variable "engine" {
  description = "Database engine"
  type        = string
}

variable "engine_version" {
  description = "Database engine version"
  type        = string
}

variable "instance_class" {
  description = "Instance class"
  type        = string
}

variable "allocated_storage" {
  description = "The allocated storage in gigabytes"
  type        = number
}

variable "is_publicly_accessible" {
  description = "Whether the RDS instance is publicly accessible"
  type        = bool
}

variable "is_multi_az" {
  description = "Whether the RDS instance is multi-AZ"
  type        = bool
}

variable "is_skip_final_snapshot" {
  description = "Whether to skip the final snapshot"
  type        = bool
}

variable "backup_retention_period" {
  description = "Backup retention period"
  type        = number
}

variable "backup_window" {
  description = "Backend up timing window"
  type        = string
}

variable "maintenance_window" {
  description = "Maintenance window"
  type        = string
}