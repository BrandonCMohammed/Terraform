module "cloudwatch_log-group" {
  source  = "../../../../modules/cloudwatch"
  create_log_group = true
  create_log_name  = "/aws/ecs"
  name_log_stream = "ecs"
  create_log_stream = true
}

