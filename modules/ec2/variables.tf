variable "env" {
  type        = string
  description = "Environment (dev/staging/prod)"
}

variable "private_subnet_ami_id" {
  description = "AMI ID for the Bastion Host (Amazon Ubuntu)"
  type        = string
}

variable "instance_type" {
  description = "Instance type for Bastion Host"
  type        = string
}

variable "vpc_id" {
  description = "VPC id"
  type        = string
}

variable "private_subnets" {
  description = "List of private subnet CIDRs for each Availability Zone"
  type        = list(string)
}

variable "key_name" {
  description = "Name of the AWS key pair to use for Bastion host"
  type        = string
}

variable "public_key_path" {
  description = "Path to your SSH public key"
  type        = string
}

variable "cidr_block" {
  description = "List of CIDR blocks allowed to access the EC2 instance"
  type        = list(string)
}