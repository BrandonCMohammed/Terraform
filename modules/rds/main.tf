module "rds" {
  source     = "terraform-aws-modules/rds/aws"
  version    = "6.12.0"
  identifier = var.identifier

  # RDS configurations
  engine            = var.engine
  engine_version    = var.engine_version
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage
  multi_az          = var.multi_az
  # db_name           = var.db_name
  storage_encrypted = var.storage_encryption
  

  # DB option group
  major_engine_version = var.major_engine_version

  # DB parameter group
  family = var.family

  create_db_option_group = false

  create_db_subnet_group = true
  # kms_key_id             = var.kms_key_id


  # license_model           = "license-included"


  # # RDS creds
  username = var.username
  password = var.password

  # Network configurations
  subnet_ids             = var.subnet_ids
  vpc_security_group_ids = var.vpc_security_group_ids


  port     = var.port

  # db_subnet_group_name   = var.db_subnet_group_name
  
  maintenance_window              = "Mon:00:00-Mon:03:00"
  backup_window                   = "03:00-06:00"
  enabled_cloudwatch_logs_exports = ["error"]
  create_cloudwatch_log_group     = true

  backup_retention_period = 1
  skip_final_snapshot     = true
  deletion_protection     = false

  performance_insights_enabled          = true
  performance_insights_retention_period = 7
  create_monitoring_role                = true
  monitoring_interval                   = 60

  options                   = []
  create_db_parameter_group = false
  license_model             = "license-included"
  timezone                  = "GMT Standard Time"
  character_set_name        = "Latin1_General_CI_AS"
  manage_master_user_password = false


}

