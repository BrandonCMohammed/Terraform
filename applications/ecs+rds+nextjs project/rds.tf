module "ecs_rds_nextjs_db" {
  source                 = "../../modules/rds"

  identifier             = "ecs-rds-nextjs-db"

  engine               = "sqlserver-ex"
  engine_version       = "15.00"
  family               = "sqlserver-ex-15.0" # DB parameter group
  major_engine_version = "15.00"             # DB option group
  instance_class       = "db.t3.large"

  allocated_storage     = 20
  multi_az               = false
  username               = "ecsadmin"
  password               = "ecsadmin"
  vpc_security_group_ids = var.vpc_security_group_ids
  subnet_ids             = var.subnet_ids
  storage_encryption     = false
  port = 1433
  # db_subnet_group_name = var.db_subnet_group_name
}


# sudo su ec2-user
# sudo curl -o /etc/yum.repos.d/mssql-tools.repo https://packages.microsoft.com/config/rhel/7/prod.repo
# sudo yum install -y mssql-tools unixODBC-devel
# echo 'export PATH="$PATH:/opt/mssql-tools/bin"' >> ~/.bashrc
# source ~/.bashrc

# Another way to connect to it

# sudo curl -o /etc/yum.repos.d/mssql-tools.repo https://packages.microsoft.com/config/rhel/8/prod.repo
# sudo yum install -y unixODBC unixODBC-devel
# sudo yum install -y mssql-tools
# echo 'export PATH="$PATH:/opt/mssql-tools18/bin"' >> ~/.bashrc
# source ~/.bashrc


# sqlcmd -S ecs-rds-nextjs-db.cs3g6aqm6s3t.us-east-1.rds.amazonaws.com -U ecsadmin -P ecsadmin


# SELECT name FROM sys.databases;
# CREATE DATABASE TestDB;
# USE TestDB;

# SELECT TABLE_SCHEMA, TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE'; GO
# CREATE TABLE dbo.TestDB (id INT PRIMARY KEY, name NVARCHAR(50) NOT NULL, email NVARCHAR(50) NOT NULL);
# SELECT name FROM sys.tables;
# INSERT INTO dbo.TestDB (id, name, email) VALUES (1, 'Sample1', 'Sample1@gmail.com');
# ecs-rds-nextjs-db.cs3g6aqm6s3t.us-east-1.rds.amazonaws.com
# ecs-rds-nextjs-db.cs3g6aqm6s3t.us-east-1.rds.amazonaws.com