module "ecr" {
  source = "terraform-aws-modules/ecr/aws"

  repository_name = var.repository_name

  # repository_read_write_access_arns = var.repository_read_write_access_arns

  repository_lifecycle_policy = jsonencode({ rules = var.repository_lifecycle_policy_rules })

  tags = var.tags
}
