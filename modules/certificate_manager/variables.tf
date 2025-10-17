variable "env" {
  description = "The environment for the EC2 instance"
  type        = string
}

variable "validation_method" {
  description = "Validation method for certificate manager"
  type        = string
}

variable "domain_name" {
  description = "Domain name of UI"
  type        = string
}
