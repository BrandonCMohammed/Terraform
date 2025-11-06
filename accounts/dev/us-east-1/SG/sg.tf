module "vpc_sg" {
  source = "terraform-aws-modules/security-group/aws//modules/http-80"

  name        = "vpc_sg"
  description = "Security group for alb"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

  ingress_cidr_blocks = ["10.0.0.0/16"]

  ingress_with_cidr_blocks = [
    {
      from_port   = 1433
      to_port     = 1433
      protocol    = "tcp"
      description = "SqlServer access from within VPC"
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

module "vpc_ep_sg" {
  source = "terraform-aws-modules/security-group/aws//modules/http-80"

  name        = "vpc_ep_sg"
  description = "Security group for vpc endpoints"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

  ingress_cidr_blocks = ["10.0.0.0/16"]

  ingress_with_cidr_blocks = [
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      description = "Front end"
      cidr_blocks = "10.0.0.0/16"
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

module "ecs_sg" {
  source = "terraform-aws-modules/security-group/aws//modules/http-80"

  name        = "ecs_sg"
  description = "Security group for ecs"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

  ingress_cidr_blocks = ["10.0.0.0/16"]

  ingress_with_cidr_blocks = [
    {
      from_port   = 3000
      to_port     = 3000
      protocol    = "tcp"
      description = "Front end"
      cidr_blocks = "10.0.0.0/16"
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

module "rds_sg" {
  source = "terraform-aws-modules/security-group/aws//modules/http-80"

  name        = "rds_sg"
  description = "Security group for rds"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

  ingress_with_cidr_blocks = [
    {
      from_port   = 1433
      to_port     = 1433
      protocol    = "tcp"
      description = "SqlServer access from within VPC"
      cidr_blocks = "10.0.0.0/16"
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

module "alb_sg" {
  source = "terraform-aws-modules/security-group/aws//modules/http-80"

  name        = "alb_sg"
  description = "Security group for alb"
  vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

  ingress_cidr_blocks = ["10.0.0.0/16"]

  ingress_with_cidr_blocks = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      description = "Front end"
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

# module "ec2_sg" {
#   source = "terraform-aws-modules/security-group/aws//modules/http-80"

#   name        = "ec2_sg"
#   description = "Security group for ec2"
#   vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

#   ingress_cidr_blocks = ["10.0.0.0/16"]

#   ingress_with_cidr_blocks = [
#     {
#       from_port   = 3000
#       to_port     = 3000
#       protocol    = "tcp"
#       description = "Front end"
#       cidr_blocks = "10.0.0.0/16"
#     },

#   ]

#   egress_with_cidr_blocks = [
#     {
#       from_port   = 0
#       to_port     = 0
#       protocol    = "-1"
#       description = "Front end ports"
#       cidr_blocks = "0.0.0.0/0"
#     },

#   ]
# }

# module "ach_alb_sg" {
#   source = "terraform-aws-modules/security-group/aws//modules/http-80"

#   name        = "ach_alb_sg"
#   description = "Security group for ach alb"
#   vpc_id      = data.terraform_remote_state.vpc.outputs.vpc_id

#   ingress_cidr_blocks = ["10.0.0.0/16"]

#   ingress_with_cidr_blocks = [
#     {
#       from_port   = 80
#       to_port     = 80
#       protocol    = "tcp"
#       description = "Front end"
#       cidr_blocks = "0.0.0.0/0"
#     },

#   ]

#   egress_with_cidr_blocks = [
#     {
#       from_port   = 0
#       to_port     = 0
#       protocol    = "-1"
#       description = "Front end ports"
#       cidr_blocks = "0.0.0.0/0"
#     },

#   ]
# }


