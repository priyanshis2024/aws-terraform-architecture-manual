# Security group for EC2
resource "aws_security_group" "app_sg" {
  name   = "${var.env}-app-sg"
  vpc_id = var.vpc_id

  # Allow EC2 to connect to RDS
    egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = var.cidr_block
    description = "All outbound traffic"
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = var.cidr_block
    description = "SSH open"
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = var.cidr_block
    description = "HTTP open"
  }

}

# Key pair for SSH
# resource "aws_key_pair" "key_pair" {
#   key_name   = "${var.env}-${var.key_name}"
#   public_key = file(var.public_key_path)

#   tags = {
#     Name        = "${var.env}-${var.key_name}"
#     Environment = var.env
#   }
# }

resource "aws_key_pair" "key_pair" {
  count = length(var.private_subnets)
  key_name   = "${var.env}-${var.key_name}-${count.index + 1}"
  public_key = file(var.public_key_path)

  tags = {
    Name        = "${var.env}-${var.key_name}-${count.index + 1}"
    Environment = var.env
  }
}

resource "aws_instance" "app_server" {
  count = length(var.private_subnets)

  ami                         = var.private_subnet_ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.private_subnets[count.index]
  vpc_security_group_ids      = [aws_security_group.app_sg.id]
#   key_name                    = aws_key_pair.key_pair.key_name
    key_name                    = aws_key_pair.key_pair[count.index].key_name
  associate_public_ip_address = false

  user_data = templatefile("${path.module}/script.sh.tpl", {
    APP_PY               = file("${path.module}/code/app.py")
    REQUIREMENTS_TXT     = file("${path.module}/code/requirements.txt")
    LIQUIBASE_PROPERTIES = file("${path.module}/code/liquibase.properties")
    CHANGELOG            = file("${path.module}/code/liquibase/changelogs/001.xml")
  })

  tags = {
    Name        = "${var.env}-app-server-${count.index + 1}"
    Environment = var.env
  }
}


# EC2 instance in private subnet (Ubuntu)
# resource "aws_instance" "app_server" {
#   ami                         = var.private_subnet_ami_id
#   instance_type               = var.instance_type
#   subnet_id                   = element(var.private_subnets, 0) # here i want to create in all private subnets
#   vpc_security_group_ids      = [aws_security_group.app_sg.id]
#   key_name                    = aws_key_pair.key_pair.key_name
#   associate_public_ip_address = false

#   user_data = templatefile("${path.module}/script.sh.tpl", {
#     APP_PY               = file("${path.module}/code/app.py")
#     REQUIREMENTS_TXT     = file("${path.module}/code/requirements.txt")
#     LIQUIBASE_PROPERTIES = file("${path.module}/code/liquibase.properties")
#     CHANGELOG            = file("${path.module}/code/liquibase/changelogs/001.xml")
#   })

#   tags = {
#     Name        = "${var.env}-app-server"
#     Environment = var.env
#   }
# }
