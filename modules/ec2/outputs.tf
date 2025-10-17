# Public IP (useful if you attach a NAT or public IP later)
# output "app_server_public_ip" {
#   value       = aws_instance.app_server.public_ip
#   description = "Public IP of the EC2 app server (empty if no public IP assigned)"
# }

# # Private IP (inside VPC)
# output "app_server_private_ip" {
#   value       = aws_instance.app_server.private_ip
#   description = "Private IP of the EC2 app server"
# }

# Security group ID
output "app_server_sg_id" {
  value       = aws_security_group.app_sg.id
  description = "Security group ID assigned to the EC2 app server"
}

# Key pair name used for SSH
output "app_server_key_name" {
#   value       = aws_key_pair.key_pair.key_name
    # value       = aws_key_pair.key_pair[0].key_name
    value  = aws_key_pair.key_pair[*].key_name
  description = "Key pair name used for the EC2 app server"
}

# SSH command to connect to EC2 (assuming private key available locally)
# output "app_server_ssh_command" {
#   value       = "ssh -i ${var.public_key_path} ubuntu@${aws_instance.app_server.private_ip}"
#   description = "Command to SSH into the EC2 app server"
# }

# output "app_server_url" {
#   value       = "http://${aws_instance.app_server.private_ip}:8000/docs"
#   description = "URL to access the FastAPI app on the EC2 instance"
# }

output "app_server_private_ip" {
  value = [for inst in aws_instance.app_server : inst.private_ip]
}

output "app_server_public_ip" {
  value = [for inst in aws_instance.app_server : inst.public_ip]
}

output "app_server_ssh_command" {
  value = [for inst in aws_instance.app_server :
    "ssh -i ${var.public_key_path} ubuntu@${inst.private_ip}"
  ]
}

output "app_server_url" {
  value = [for inst in aws_instance.app_server :
    "http://${inst.private_ip}:8000/docs"
  ]
}
