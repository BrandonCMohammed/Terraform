module "vpc-endpoints" {
  source  = "terraform-aws-modules/vpc/aws//modules/vpc-endpoints"
  version = "<6.0.1"
  vpc_id = var.vpc_id
  security_group_ids = var.security_group_ids
  endpoints = var.endpoints
}