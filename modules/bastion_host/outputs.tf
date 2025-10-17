output "bastion_public_ip" {
  value       = aws_instance.bastion.public_ip
  description = "Public IP of the Bastion Host"
}

output "bastion_ssh_command" {
  value       = "ssh -i ./infra/terra-key-ec2 ec2-user@${aws_instance.bastion.public_ip}"
  description = "Command to SSH into Bastion Host"
}

output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "VPC ID"
}

output "public_subnets" {
  value       = module.vpc.public_subnets
  description = "List of public subnets"
}

output "private_subnets" {
  value       = module.vpc.private_subnets
  description = "List of private subnets"
}

output "intra_subnets" {
  value       = module.vpc.intra_subnets
  description = "List of intra/isolated subnets"
}

output "lambda_sg_id" {
  value       = aws_security_group.bastion_sg.id
  description = "Security group id for the lambda"
}

output "route_table_ids" {
  value = module.vpc.public_route_table_ids
}

output "vpc_security_group_ids" {
  # value = module.vpc.default_security_group_id
  value = [module.vpc.default_security_group_id]
}

output internet_gateway_id {
  value       = module.vpc.igw_id
  description = "Internet Gateway ID"
}

output "nat_gateway_ids" {
  # value       = module.vpc.nat_gateway_ids
  value       = aws_nat_gateway.nat_gateway.id
  description = "NAT Gateway IDs"
}
