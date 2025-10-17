
variable "env" {
  description = "The environment for the S3 bucket"
  type        = string
}

variable "ui_bucket" {
  description = "UI hosting bucket name"
  type        = string
}

variable "appsync_api_url" {
  type        = string
  description = "AppSync API URL"
}

variable "appsync_api_key" {
  type        = string
  description = "AppSync API Key"
}
