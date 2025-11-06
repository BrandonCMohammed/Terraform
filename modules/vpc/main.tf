module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "<6.0.0"
  name    = var.name
  cidr    = var.cidr

  azs             = var.azs
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets
  database_subnets = var.database_subnets
  database_subnet_group_name = var.database_subnet_group_name

  enable_nat_gateway = var.enable_nat_gateway
  enable_vpn_gateway = var.enable_vpn_gateway
  create_igw  = var.create_igw 

  # Cloudwatch log group and IAM role will be created
  enable_flow_log                      = true
  create_flow_log_cloudwatch_log_group = true
  create_flow_log_cloudwatch_iam_role  = true

  flow_log_max_aggregation_interval         = 60
  flow_log_cloudwatch_log_group_name_prefix = "/aws/vpc-flow-logs/"
  flow_log_cloudwatch_log_group_name_suffix = "test-logs"
  flow_log_cloudwatch_log_group_class       = "INFREQUENT_ACCESS"
  create_database_subnet_group = true
  tags                                      = var.tags
}

