module "sg_ecm_db" {
  source = "terraform-aws-modules/security-group/aws//modules/http-80"

  name        = "ecm_db_sg"
  description = "Security group for ecm db"
  # vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id
  vpc_id      = var.vpc_id

  ingress_cidr_blocks = ["10.0.0.0/16"]

  ingress_with_cidr_blocks = [
    {
      from_port   = 1433
      to_port     = 1433
      protocol    = "tcp"
      description = "ECM db access from within VPC"
      cidr_blocks = "0.0.0.0/0"
    },

  ]

  egress_with_cidr_blocks = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      description = "Front end ports"
      cidr_blocks = "0.0.0.0/0"
    },

  ]
}