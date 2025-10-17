variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "env" {
  description = "The environment for the S3 bucket"
  type        = string
}

variable "aws_profile" {
  description = "AWS profile"
  type        = string
  default     = "ad-sandbox"
}

# variable s3_resource_count {
#   description = "S3 resource count"
#   type = string
# }