# Data Source: Latest Ubuntu AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


# Launch Template
resource "aws_launch_template" "ecs" {
  name_prefix   = "${var.env}-${var.ecs_name}-lt"
  image_id      = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  iam_instance_profile {
    name = var.iam_instance_profile
  }

  vpc_security_group_ids = var.security_groups

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "${var.env}-${var.ecs_name}"
    }
  }
}


# Auto Scaling Group
resource "aws_autoscaling_group" "ecs" {
  desired_capacity     = var.desired_capacity
  max_size             = var.max_size
  min_size             = var.min_size
  vpc_zone_identifier  = var.private_subnets
  target_group_arns    = [var.alb_target_group_arn]
  health_check_type    = "EC2"
  health_check_grace_period = 300
  force_delete         = true

  launch_template {
    id      = aws_launch_template.ecs.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.env}-${var.ecs_name}"
    propagate_at_launch = true
  }
}


# ECS Cluster
resource "aws_ecs_cluster" "this" {
  name = "${var.env}-${var.ecs_name}"
}


# ECS Task Definition
resource "aws_ecs_task_definition" "this" {
  family                   = "${var.env}-${var.ecs_name}-task"
  network_mode             = "bridge" # EC2 launch type
  requires_compatibilities = ["EC2"]

  container_definitions = jsonencode([
    {
      name      = var.container_name
      image     = var.container_image
      cpu       = 256
      memory    = 512
      essential = true
      portMappings = [
        {
          containerPort = var.container_port
          hostPort      = var.container_port
        }
      ]
    }
  ])
}


# ECS Service
resource "aws_ecs_service" "this" {
  name            = "${var.env}-${var.ecs_name}"
  cluster         = aws_ecs_cluster.this.id
  launch_type     = "EC2"
  desired_count   = var.desired_capacity
  task_definition = aws_ecs_task_definition.this.arn

  load_balancer {
    target_group_arn = var.alb_target_group_arn
    container_name   = var.container_name
    container_port   = var.container_port
  }

  depends_on = [aws_autoscaling_group.ecs]
}
