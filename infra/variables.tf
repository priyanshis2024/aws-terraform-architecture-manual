variable "aws_profile" {
  description = "AWS profile"
  type        = string
}

variable "ap_south_aws_region" {
  description = "AWS region"
  type        = string
}

variable "ap_southeast_aws_region" {
  description = "AWS region"
  type        = string
}

variable "us_east_aws_region" {
  description = "AWS region"
  type        = string
}

variable "env" {
  description = "The environment for the EC2 instance"
  type        = string
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
}

# variable "vpc_id" {
#   description = "VPC id"
#   type = string
# }

variable "cidr" {
  description = "CIDR block value"
  type        = string
}

variable "azs" {
  description = "List of Availability Zones to use for the deployment"
  type        = list(string)
}

variable "public_subnets" {
  description = "List of public subnet CIDRs for each Availability Zone"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnet CIDRs for each Availability Zone"
  type        = list(string)
}

variable "intra_subnets" {
  description = "List of intra (or internal) subnet CIDRs for each Availability Zone"
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Flag for the enabling the NAT gateway"
  type        = bool
}

variable "single_nat_gateway" {
  description = "Flag for the enabling the single NAT gateway"
  type        = bool
}

variable "cidr_block" {
  description = "List of CIDR blocks allowed to access the EC2 instance"
  type        = list(string)
}

variable "protocol" {
  description = "Protocol to allow for inbound access"
  type        = string
}

variable "ssh_port" {
  description = "Port for SSH access"
  type        = number
}

variable "http_port" {
  description = "Port for HTTP access"
  type        = number
}

variable "postgres_port" {
  description = "Port for Postgres"
  type        = number
}

variable "key_name" {
  description = "Name of the AWS key pair to use for Bastion host"
  type        = string
}

variable "public_key_path" {
  description = "Path to your SSH public key"
  type        = string
}

variable "bastion_sg_name" {
  description = "Bastion host security group name"
  type        = string
}

variable "bastion_host_name" {
  description = "Bastion host name"
  type        = string
}

# variable route_table_ids {
#   description = "All route tables ids"
#   type        = list(string)
# }

variable "ami_id" {
  description = "AMI ID for the Bastion Host (Amazon Ubuntu)"
  type        = string
}

variable "instance_type" {
  description = "Instance type for Bastion Host"
  type        = string
}

# Cognito
variable "user_pool_name" {
  description = "Name of the Cognito User Pool"
  type        = string
}

variable "client_name" {
  description = "Name of the Cognito User Pool Client"
  type        = string
}

variable "domain_prefix" {
  description = "Domain prefix for Cognito hosted UI"
  type        = string
}

variable "is_uppercase" {
  description = "Flag for the uppercase letters"
  type        = bool
}

variable "is_lowercase" {
  description = "Flag for the uppercase letters"
  type        = bool
}

variable "is_numbers" {
  description = "Flag for the numbers"
  type        = bool
}

variable "is_symbols" {
  description = "Flag for the symbols"
  type        = bool
}

variable "password_length" {
  description = "Length on the password"
  type        = number
}

variable "signup_parameter_1" {
  description = "Sign up parameters"
  type        = string
}

variable "signup_parameter_2" {
  description = "Sign up parameters"
  type        = string
}

variable "is_parameter_1_required" {
  description = "Flag for the paramter 1 requirement"
  type        = bool
}

variable "is_parameter_2_required" {
  description = "Flag for the paramter 2 requirement"
  type        = bool
}

variable "is_parameter_1_mutable" {
  description = "Flag for the paramter 1 mutablity"
  type        = bool
}

variable "is_parameter_2_mutable" {
  description = "Flag for the paramter 2 mutablity"
  type        = bool
}

variable "callback_urls" {
  description = "Callback URLs"
  type        = list(string)
}

variable "logout_urls" {
  description = "Logout URLs"
  type        = list(string)
}

variable "auto_verified_attributes" {
  description = "Auto verified attributes"
  type        = list(string)
}

# certificate manager
variable "validation_method" {
  description = "Validation method for certificate manager"
  type        = string
}

variable "domain_name" {
  description = "Domain name of UI"
  type        = string
}

# S3 variables
variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

# cloudfront s3 hosting
variable "ui_bucket" {
  description = "UI hosting bucket name"
  type        = string
}

# app sync - lambda
variable "vpc_module_name" {
  type        = string
  description = "The Terraform module name for your VPC (to get public subnets and SG)"
}

# RDS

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

# EC2 - backend
variable "private_subnet_ami_id" {
  description = "AMI ID for the Bastion Host (Amazon Ubuntu)"
  type        = string
}

# SNS
variable "notification_number" {
  type        = string
  description = "SNS notification number"
}

# cloudwatch
variable "log_group_name" {
  type        = string
  description = "Name of the CloudWatch Log Group"
}

variable "retention_in_days" {
  type    = number
  default = 30
}

# cloudtrail
variable "trail_name" {
  type        = string
  description = "Name of the CloudTrail trail"
}

# ALB name
variable "alb_name" {}

# ECS
variable "ecs_name" {}
variable "ec2_ami" {}
variable "desired_capacity" {}
variable "max_size" {}
variable "min_size" {}
variable "iam_instance_profile" {}
variable "container_name" {}
variable "container_port" {}
variable "container_image" {}
