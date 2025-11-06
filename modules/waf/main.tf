module "waf" {
  source  = "cloudposse/waf/aws"
  version = "1.8.1"
  # insert the 1 required variable here
  name = var.name
  visibility_config = var.visibility_config
}