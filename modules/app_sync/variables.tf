variable "env" {
  type        = string
  description = "Environment (dev/staging/prod)"
}

variable "vpc_module_name" {
  type        = string
  description = "The Terraform module name for your VPC (to get public subnets and SG)"
}

variable "public_subnets" {
  type        = list(string)
  description = "Public subnet IDs from VPC"
}

variable "vpc_id" {
  description = "VPC id"
  type        = string
}

variable "route_table_ids" {
  description = "All route tables ids"
  type        = list(string)
}

variable "lambda_sg_ids" {
  type        = list(string)
  description = "Security group IDs for Lambda"
}