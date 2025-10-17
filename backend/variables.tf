variable "aws_region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "aws_profile" {
  description = "The AWS CLI profile to use"
  type        = string
}

variable "table_name" {
  description = "The DynamoDB table name for state locking"
  type        = string
}

variable "hash_key" {
  description = "The hash key for the DynamoDB table"
  type        = string
}

variable "bucket_name" {
  description = "The S3 bucket name for storing the Terraform state file"
  type        = string
}

variable "file_key" {
  description = "The S3 object key for the Terraform state file"
  type        = string
}

variable "version_state" {
  description = "Enable versioning for the S3 bucket"
  type        = string
}