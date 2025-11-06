module "vpc_endpoints" {
  source = "../../../../modules/vpc_endpoints"

  vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id
  security_group_ids = [data.terraform_remote_state.sg.outputs.vpc_ep_sg_id]
  
  endpoints = {
    s3 = {
      service             = "s3"
      private_dns_enabled = true
      # dns_options = {
      #   private_dns_only_for_inbound_resolver_endpoint = false
      # }
      route_table_ids = data.terraform_remote_state.vpc.outputs.private_route_table_ids
      # vpc_endpoint_type = "Gateway"
      service_type    = "Gateway"
      tags = { Name = "s3-vpc-endpoint" }
    },
    ecs = {
      service             = "ecs"
      private_dns_enabled = true
      subnet_ids          = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
      subnet_configurations = [
        for v in data.terraform_remote_state.vpc.outputs.private_subnet_objects :
        {
          ipv4      = cidrhost(v.cidr_block, 10)
          subnet_id = v.id
        }
      ]
    },
    ecs_telemetry = {
      create              = true
      service             = "ecs-telemetry"
      private_dns_enabled = true
      subnet_ids          = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
    },
    ecr_api = {
      service             = "ecr.api"
      private_dns_enabled = true
      subnet_ids          = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
      policy              = data.aws_iam_policy_document.ecr_endpoint_policy.json
    },
    ecr_dkr = {
      service             = "ecr.dkr"
      private_dns_enabled = true
      subnet_ids          = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
      policy              = data.aws_iam_policy_document.ecr_endpoint_policy.json
    },
    logs = {
      service             = "logs"
      private_dns_enabled = true
      subnet_ids          = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
    },
    sts = {
      service             = "sts"
      service_type        = "Interface"
      private_dns_enabled = true
      subnet_ids          = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
      tags = {
        Name = "sts-endpoint"
      }
    },
    rds = {
      service             = "rds"
      private_dns_enabled = true
      subnet_ids          = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
      # security_group_ids  = [aws_security_group.rds.id]
    },
  }
}

data "aws_iam_policy_document" "ecr_endpoint_policy" {
  statement {
    effect = "Allow"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = [
      "ecr:GetAuthorizationToken",
      "ecr:BatchCheckLayerAvailability",
      "ecr:GetDownloadUrlForLayer",
      "ecr:BatchGetImage"
    ]

    resources = ["*"]
  }
}
