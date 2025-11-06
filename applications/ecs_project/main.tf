module "ecs" {
  source = "../../modules/ecs"

  cluster_name = var.cluster_name
  cluster_configuration = var.cluster_configuration

  fargate_capacity_providers = var.fargate_capacity_providers

  services = var.services

  tags = var.tags
}