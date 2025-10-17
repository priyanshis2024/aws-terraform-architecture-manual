variable "env" {
  description = "The environment for the S3 bucket"
  type        = string
}

variable "log_group_name" {
  type        = string
  description = "Name of the CloudWatch Log Group"
}

variable "retention_in_days" {
  type    = number
  default = 30
}

# variable "trail_name" {
#   type        = string
#   description = "Name of the CloudTrail trail"
# }

# variable "bucket_name" {
#   type        = string
#   description = "The name of the S3 bucket where CloudTrail logs will be stored"
# }