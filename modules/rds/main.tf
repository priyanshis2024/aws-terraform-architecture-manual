resource "aws_db_instance" "postgresdb" {
  allocated_storage         = var.allocated_storage
  identifier                = "${var.env}-${var.db_name}"
  db_subnet_group_name      = var.intra_subnet_group_name
  engine                    = var.engine
  engine_version            = var.engine_version
  instance_class            = var.instance_class
  username                  = var.db_username
  password                  = var.db_password
  vpc_security_group_ids    = var.vpc_security_group_ids
  publicly_accessible       = var.is_publicly_accessible
  multi_az                  = var.is_multi_az
  backup_retention_period   = var.backup_retention_period
  backup_window             = var.backup_window
  maintenance_window        = var.maintenance_window
  skip_final_snapshot       = var.is_skip_final_snapshot
  final_snapshot_identifier = "${var.env}-${var.db_name}-final-snapshot"
  tags = {
    Name        = "${var.env}-${var.db_name}"
    Environment = var.env
  }
}