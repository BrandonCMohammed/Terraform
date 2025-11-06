module "cloudwatch_log-group" {
  source  = "terraform-aws-modules/cloudwatch/aws//modules/log-group"
  version = "5.7.1"
  create  = var.create_log_group
  name    = var.create_log_name

}

module "cloudwatch_log-stream" {
  source         = "terraform-aws-modules/cloudwatch/aws//modules/log-stream"
  version        = "5.7.1"
  create         = var.create_log_stream
  name           = var.name_log_stream
  log_group_name = module.cloudwatch_log-group.cloudwatch_log_group_name
}
