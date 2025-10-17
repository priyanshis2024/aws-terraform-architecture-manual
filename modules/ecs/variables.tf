variable "env" {
  description = "The environment for the EC2 instance"
  type        = string
}

variable "ecs_name" {}
variable "private_subnets" {
  type = list(string)
}
variable "instance_type" {}
variable "ec2_ami" {}
variable "desired_capacity" {}
variable "max_size" {}
variable "min_size" {}
variable "security_groups" {
  type = list(string)
}
variable "iam_instance_profile" {}
variable "alb_target_group_arn" {}
variable "container_name" {}
variable "container_port" {}
variable "container_image" {}
