module "sg" {
  source = "terraform-aws-modules/security-group/aws//modules/http-80"
  version = "<6.0.0"

  name        = var.name
  description = var.description
  vpc_id      = var.vpc_id

  ingress_cidr_blocks = var.ingress_cidr_blocks

  ingress_with_cidr_blocks = var.ingress_with_cidr_blocks

  egress_with_cidr_blocks = var.egress_with_cidr_blocks
}
