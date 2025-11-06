module "ecm_efs" {
  source  = "../../modules/efs"
  
}

module "ecm_elasticache" {
  source  = "../../modules/elasticache"
  subnet_ids = var.subnet_ids
  vpc_id = var.vpc_id
  
}

module "ecm_s3" {
  source  = "../../modules/s3"
  
}

# Add a rds and a ecs module here later

module "ecm_DB" {
  source                 = "../../modules/rds"

  identifier             = "ecm-db"

  engine               = "sqlserver-ex"
  engine_version       = "15.00"
  family               = "sqlserver-ex-15.0" # DB parameter group
  major_engine_version = "15.00"             # DB option group
  instance_class       = "db.t3.large"

  allocated_storage     = 20
  multi_az               = false
  username               = "ecmadmin"
  password               = "ecmadmin"
  vpc_security_group_ids = module.sg_ecm_db.this_security_group_id
  subnet_ids             = var.subnet_ids
  storage_encryption     = false
  port = 1443
  # db_subnet_group_name = var.db_subnet_group_name
}