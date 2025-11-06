module "ecs" {
  source = "terraform-aws-modules/ecs/aws"
  version = "5.12.1"

  cluster_name = var.cluster_name
  cluster_configuration = var.cluster_configuration

  fargate_capacity_providers = var.fargate_capacity_providers

  services = var.services

  

  tags = var.tags
}