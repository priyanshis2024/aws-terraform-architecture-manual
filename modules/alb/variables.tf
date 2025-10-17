variable "env" {
  description = "The environment for the EC2 instance"
  type        = string
}

variable "alb_name" {}
variable "vpc_id" {}
variable "public_subnets" {
  type = list(string)
}
variable "security_groups" {
  type = list(string)
}
