# Use prebuilt VPC module
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.3.0"

  name = "${var.env}-${var.vpc_name}"
  cidr = var.cidr

  azs             = var.azs
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  intra_subnets   = var.intra_subnets

  enable_nat_gateway = false
  single_nat_gateway = false

  tags = {
    Name        = "${var.env}-${var.vpc_name}"
    Environment = var.env
  }
}

# Elastic IP for NAT gateway
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name        = "${var.env}-nat-eip"
    Environment = var.env
  }
}

resource "aws_nat_gateway" "nat_gateway" {
  allocation_id = aws_eip.nat.id
  subnet_id     = element(module.vpc.public_subnets, 2)  # 👈 3rd subnet
  depends_on    = [module.vpc]  # ensure VPC + IGW exist

  tags = {
    Name        = "${var.env}-nat-gateway"
    Environment = var.env
  }
}

# # Internet gateway in the VPC
# resource "aws_internet_gateway" "igw" {
#   vpc_id = module.vpc.vpc_id

#   tags = {
#     Name        = "${var.env}-igw"
#     Environment = var.env
#   }
# }

# Security group for Bastion Host (SSH from your IP only)
resource "aws_security_group" "bastion_sg" {
  name        = "${var.env}-${var.bastion_sg_name}"
  description = "Allow SSH access from my IP"
  vpc_id      = module.vpc.vpc_id

  ingress {
    from_port   = var.ssh_port
    to_port     = var.ssh_port
    protocol    = var.protocol
    cidr_blocks = var.cidr_block
    description = "SSH open"
  }

  ingress {
    from_port   = var.postgres_port
    to_port     = var.postgres_port
    protocol    = var.protocol
    cidr_blocks = var.cidr_block
    description = "Allow postgres"
  }

  ingress {
    from_port   = var.http_port
    to_port     = var.http_port
    protocol    = var.protocol
    cidr_blocks = var.cidr_block
    description = "HTTP open"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr_block
    description = "All can accesss"
  }

  tags = {
    Name        = "${var.env}-${var.bastion_sg_name}"
    Environment = var.env
  }
}

# Key pair for SSH
resource "aws_key_pair" "key_pair" {
  key_name   = "${var.env}-${var.key_name}"
  public_key = file(var.public_key_path)

  tags = {
    Name        = "${var.env}-${var.key_name}"
    Environment = var.env
  }
}

# Bastion Host in the first public subnet 
resource "aws_instance" "bastion" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = module.vpc.public_subnets[0] # First AZ public subnet
  vpc_security_group_ids      = [aws_security_group.bastion_sg.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.key_pair.key_name

  tags = {
    Name        = "${var.env}-${var.bastion_host_name}"
    Environment = var.env
  }
}


resource "aws_db_subnet_group" "intra" {
  name       = "${var.env}-intra-db-subnet-group"
  subnet_ids = module.vpc.intra_subnets

  tags = {
    Name = "${var.env}-intra-db-subnet-group"
  }
}

output "intra_subnet_group_name" {
  value       = aws_db_subnet_group.intra.name
  description = "DB subnet group name for intra subnets"
}
