variable "env" {
  description = "The environment for the EC2 instance"
  type        = string
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
}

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

variable "ami_id" {
  description = "AMI ID for the Bastion Host (Amazon Ubuntu)"
  type        = string
}

variable "instance_type" {
  description = "Instance type for Bastion Host"
  type        = string
}

# variable "vpc_id" {
#   description = "VPC id"
#   type = string
# }

# variable route_table_ids {
#   description = "All route tables ids"
#   type        = list(string)
# }