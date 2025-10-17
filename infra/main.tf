locals {
  configs = {
    dev = {
      # bastion host
      vpc_name           = var.vpc_name
      cidr               = var.cidr
      azs                = var.azs
      public_subnets     = var.public_subnets
      private_subnets    = var.private_subnets
      intra_subnets      = var.intra_subnets
      enable_nat_gateway = var.enable_nat_gateway
      single_nat_gateway = var.single_nat_gateway
      cidr_block         = var.cidr_block
      protocol           = var.protocol
      ssh_port           = var.ssh_port
      http_port          = var.http_port
      postgres_port      = var.postgres_port
      key_name           = var.key_name
      public_key_path    = var.public_key_path
      ami_id             = var.ami_id
      instance_type      = var.instance_type
      bastion_sg_name    = var.bastion_sg_name
      bastion_host_name  = var.bastion_host_name


      # cognito
      is_uppercase             = var.is_uppercase
      is_lowercase             = var.is_lowercase
      is_numbers               = var.is_numbers
      is_symbols               = var.is_symbols
      password_length          = var.password_length
      signup_parameter_1       = var.signup_parameter_1
      signup_parameter_2       = var.signup_parameter_2
      is_parameter_1_required  = var.is_parameter_1_required
      is_parameter_2_required  = var.is_parameter_2_required
      is_parameter_1_mutable   = var.is_parameter_1_mutable
      is_parameter_2_mutable   = var.is_parameter_2_mutable
      user_pool_name           = var.user_pool_name
      client_name              = var.client_name
      domain_prefix            = var.domain_prefix
      auto_verified_attributes = var.auto_verified_attributes
      callback_urls            = var.callback_urls
      logout_urls              = var.logout_urls

      # s3 variables
      # s3_resource_count = var.s3_resource_count
      bucket_name = var.bucket_name

      # certificates manager
      validation_method = var.validation_method
      domain_name       = var.domain_name

      # cloudfront
      ui_bucket = var.ui_bucket

      # app sync - lambda
      vpc_module_name = var.vpc_module_name

      # RDS
      db_name                 = var.db_name
      db_username             = var.db_username
      db_password             = var.db_password
      engine                  = var.engine
      engine_version          = var.engine_version
      instance_class          = var.instance_class
      allocated_storage       = var.allocated_storage
      is_publicly_accessible  = var.is_publicly_accessible
      is_multi_az             = var.is_multi_az
      is_skip_final_snapshot  = var.is_skip_final_snapshot
      backup_retention_period = var.backup_retention_period
      backup_window           = var.backup_window
      maintenance_window      = var.maintenance_window

      # EC2 - backend
      private_subnet_ami_id = var.private_subnet_ami_id

      # SNS 
      notification_number = var.notification_number

      # cloudwatch
      retention_in_days = var.retention_in_days
      log_group_name    = var.log_group_name

      # cloudtrail
      # trail_name = var.trail_name

      # ALB
      alb_name          = var.alb_name

      # ECS
      ecs_name = var.ecs_name
      ec2_ami = var.ec2_ami
      desired_capacity = var.desired_capacity
      max_size = var.max_size
      min_size = var.min_size
      iam_instance_profile = var.iam_instance_profile
      container_name = var.container_name
      container_port = var.container_port
      container_image = var.container_image
    }
    prod = {
      vpc_name           = var.vpc_name
      cidr               = var.cidr
      azs                = var.azs
      public_subnets     = var.public_subnets
      private_subnets    = var.private_subnets
      intra_subnets      = var.intra_subnets
      enable_nat_gateway = var.enable_nat_gateway
      single_nat_gateway = var.single_nat_gateway
      cidr_block         = var.cidr_block
      protocol           = var.protocol
      ssh_port           = var.ssh_port
      http_port          = var.http_port
      key_name           = var.key_name
      public_key_path    = var.public_key_path
      ami_id             = var.ami_id
      instance_type      = var.instance_type
      bastion_sg_name    = var.bastion_sg_name
      bastion_host_name  = var.bastion_host_name
    }
    staging = {
      vpc_name           = var.vpc_name
      cidr               = var.cidr
      azs                = var.azs
      public_subnets     = var.public_subnets
      private_subnets    = var.private_subnets
      intra_subnets      = var.intra_subnets
      enable_nat_gateway = var.enable_nat_gateway
      single_nat_gateway = var.single_nat_gateway
      cidr_block         = var.cidr_block
      protocol           = var.protocol
      ssh_port           = var.ssh_port
      http_port          = var.http_port
      key_name           = var.key_name
      public_key_path    = var.public_key_path
      ami_id             = var.ami_id
      instance_type      = var.instance_type
      bastion_sg_name    = var.bastion_sg_name
      bastion_host_name  = var.bastion_host_name
    }
  }
}

module "bastion_host" {
  source             = "../modules/bastion_host"
  env                = terraform.workspace
  vpc_name           = local.configs[terraform.workspace].vpc_name
  cidr               = local.configs[terraform.workspace].cidr
  azs                = local.configs[terraform.workspace].azs
  public_subnets     = local.configs[terraform.workspace].public_subnets
  private_subnets    = local.configs[terraform.workspace].private_subnets
  intra_subnets      = local.configs[terraform.workspace].intra_subnets
  enable_nat_gateway = local.configs[terraform.workspace].enable_nat_gateway
  single_nat_gateway = local.configs[terraform.workspace].single_nat_gateway
  cidr_block         = local.configs[terraform.workspace].cidr_block
  protocol           = local.configs[terraform.workspace].protocol
  ssh_port           = local.configs[terraform.workspace].ssh_port
  http_port          = local.configs[terraform.workspace].http_port
  postgres_port      = local.configs[terraform.workspace].postgres_port
  key_name           = local.configs[terraform.workspace].key_name
  public_key_path    = local.configs[terraform.workspace].public_key_path
  ami_id             = local.configs[terraform.workspace].ami_id
  instance_type      = local.configs[terraform.workspace].instance_type
  bastion_sg_name    = local.configs[terraform.workspace].bastion_sg_name
  bastion_host_name  = local.configs[terraform.workspace].bastion_host_name
  providers = {
    aws = aws.ap-southeast-2
  }
}

# module "cognito" {
#   source                   = "../modules/cognito"
#   env                      = terraform.workspace
#   is_uppercase             = local.configs[terraform.workspace].is_uppercase
#   is_lowercase             = local.configs[terraform.workspace].is_lowercase
#   is_numbers               = local.configs[terraform.workspace].is_numbers
#   is_symbols               = local.configs[terraform.workspace].is_symbols
#   password_length          = local.configs[terraform.workspace].password_length
#   signup_parameter_1       = local.configs[terraform.workspace].signup_parameter_1
#   signup_parameter_2       = local.configs[terraform.workspace].signup_parameter_2
#   is_parameter_1_required  = local.configs[terraform.workspace].is_parameter_1_required
#   is_parameter_2_required  = local.configs[terraform.workspace].is_parameter_2_required
#   is_parameter_1_mutable   = local.configs[terraform.workspace].is_parameter_1_mutable
#   is_parameter_2_mutable   = local.configs[terraform.workspace].is_parameter_2_mutable
#   user_pool_name           = local.configs[terraform.workspace].user_pool_name
#   client_name              = local.configs[terraform.workspace].client_name
#   domain_prefix            = local.configs[terraform.workspace].domain_prefix
#   auto_verified_attributes = local.configs[terraform.workspace].auto_verified_attributes
#   callback_urls            = local.configs[terraform.workspace].callback_urls
#   logout_urls              = local.configs[terraform.workspace].logout_urls
# }

# module "s3" {
#   source      = "../modules/s3"
#   env         = terraform.workspace
#   bucket_name = local.configs[terraform.workspace].bucket_name
# }

# module "certificates-manager" {
#   source = "../modules/certificate_manager"
#   env    = terraform.workspace
#   providers = {
#     aws = aws.us-east-1
#   }
#   domain_name       = local.configs[terraform.workspace].domain_name
#   validation_method = local.configs[terraform.workspace].validation_method
# }

# module "appsync_lambda" {
#   source = "../modules/app_sync"
#   env    = terraform.workspace
#   providers = {
#     aws = aws.ap-southeast-2
#   }
#   vpc_module_name = local.configs[terraform.workspace].vpc_module_name
#   public_subnets  = module.bastion_host.public_subnets
#   vpc_id          = module.bastion_host.vpc_id
#   route_table_ids = module.bastion_host.route_table_ids
#   lambda_sg_ids   = [module.bastion_host.lambda_sg_id]
# }

# module "ui-cloudfront" {
#   source = "../modules/ui_host"
#   env    = terraform.workspace

#   appsync_api_url = module.appsync_lambda.graphql_api_url
#   appsync_api_key = module.appsync_lambda.graphql_api_key
#   ui_bucket       = local.configs[terraform.workspace].ui_bucket
# }

# module "rds" {
#   source                  = "../modules/rds"
#   env                     = terraform.workspace
#   vpc_security_group_ids  = module.bastion_host.vpc_security_group_ids
#   intra_subnet_group_name = module.bastion_host.intra_subnet_group_name
#   db_name                 = local.configs[terraform.workspace].db_name
#   db_username             = local.configs[terraform.workspace].db_username
#   db_password             = local.configs[terraform.workspace].db_password
#   engine                  = local.configs[terraform.workspace].engine
#   engine_version          = local.configs[terraform.workspace].engine_version
#   instance_class          = local.configs[terraform.workspace].instance_class
#   allocated_storage       = local.configs[terraform.workspace].allocated_storage
#   is_multi_az             = local.configs[terraform.workspace].is_multi_az
#   is_publicly_accessible  = local.configs[terraform.workspace].is_publicly_accessible
#   is_skip_final_snapshot  = local.configs[terraform.workspace].is_skip_final_snapshot
#   backup_retention_period = local.configs[terraform.workspace].backup_retention_period
#   backup_window           = local.configs[terraform.workspace].backup_window
#   maintenance_window      = local.configs[terraform.workspace].maintenance_window
#   providers = {
#     aws = aws.ap-southeast-2
#   }
# }

module "ec2" {
  source                = "../modules/ec2"
  env                   = terraform.workspace
  private_subnet_ami_id = local.configs[terraform.workspace].private_subnet_ami_id
  vpc_id                = module.bastion_host.vpc_id
  key_name              = local.configs[terraform.workspace].key_name
  public_key_path       = local.configs[terraform.workspace].public_key_path
  instance_type         = local.configs[terraform.workspace].instance_type
  private_subnets       = module.bastion_host.private_subnets
  cidr_block            = local.configs[terraform.workspace].cidr_block
  providers = {
    aws = aws.ap-southeast-2
  }
}


# module "sns" {
#   source               = "../modules/sns"
#   env                  = terraform.workspace
#   notification_number  = local.configs[terraform.workspace].notification_number
#   providers = {
#     aws = aws.ap-southeast-2
#   }
# }

# module "cloudwatch_logs" {
#   source = "../modules/cloudwatch_trail"
#   env    = terraform.workspace
#   log_group_name = local.configs[terraform.workspace].log_group_name
#   retention_in_days = local.configs[terraform.workspace].retention_in_days
# }

# module "cloudtrail" {
#   source                   = "../modules/cloudtrail"
#   env                      = terraform.workspace
#   trail_name               = "test-trail"
#   bucket_name              = var.bucket_name
#   cloudwatch_log_group_arn = module.cloudwatch_logs.log_group_arn
#   cloudwatch_role_arn      = module.cloudwatch_logs.role_arn
#   depends_on               = [module.cloudwatch_logs]
# }

# module cloudwatch_cloudtrail {
#   source = "../modules/cloudwatch_trail"
#   env    = terraform.workspace
#   log_group_name = local.configs[terraform.workspace].log_group_name
#   retention_in_days = local.configs[terraform.workspace].retention_in_days
#   # trail_name               = local.configs[terraform.workspace].trail_name
#   # bucket_name              = local.configs[terraform.workspace].bucket_name
# }

module alb {
  source = "../modules/alb"
  env    = terraform.workspace
  alb_name = local.configs[terraform.workspace].alb_name
  vpc_id = module.bastion_host.vpc_id
  public_subnets = module.bastion_host.public_subnets
  security_groups = module.bastion_host.vpc_security_group_ids
  providers = {
    aws = aws.ap-southeast-2
  }
}

module ecs {
  source = "../modules/ecs"
  env = terraform.workspace
  ecs_name = local.configs[terraform.workspace].ecs_name
  private_subnets = module.bastion_host.private_subnets
  instance_type = local.configs[terraform.workspace].instance_type
  ec2_ami = local.configs[terraform.workspace].ec2_ami
  desired_capacity = local.configs[terraform.workspace].desired_capacity
  max_size = local.configs[terraform.workspace].max_size
  min_size = local.configs[terraform.workspace].min_size
  security_groups = module.bastion_host.vpc_security_group_ids
  iam_instance_profile = local.configs[terraform.workspace].iam_instance_profile
  alb_target_group_arn = module.alb.target_group_arn
  container_name = local.configs[terraform.workspace].container_name
  container_port = local.configs[terraform.workspace].container_port
  container_image = local.configs[terraform.workspace].container_image
  providers = {
    aws = aws.ap-southeast-2 
  }
}