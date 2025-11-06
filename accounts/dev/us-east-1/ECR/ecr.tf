module "ecs_rds_nextjs" {
  source = "../../../../modules/ecr"

  repository_name = "ecs_rds_nextjs"

  repository_read_write_access_arns = ["arn:aws:iam::585008088357:user/Brandon-m","arn:aws:ecs:us-east-1:585008088357:cluster/ecs_project" ]

  repository_lifecycle_policy_rules = [
      {
        rulePriority = 1,
        description  = "Keep last 30 images",
        selection = {
          tagStatus     = "tagged",
          tagPrefixList = ["v"],
          countType     = "imageCountMoreThan",
          countNumber   = 30
        },
        action = {
          type = "expire"
        }
      }
    ]

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}

# module "prowler_ui" {
#   source = "../../../../modules/ecr"

#   repository_name = "prowler_ui"

#   repository_read_write_access_arns = ["arn:aws:iam::585008088357:user/Brandon-m","arn:aws:ecs:us-east-1:585008088357:cluster/ecs_project" ]

#   repository_lifecycle_policy_rules = [
#       {
#         rulePriority = 1,
#         description  = "Keep last 30 images",
#         selection = {
#           tagStatus     = "tagged",
#           tagPrefixList = ["v"],
#           countType     = "imageCountMoreThan",
#           countNumber   = 30
#         },
#         action = {
#           type = "expire"
#         }
#       }
#     ]

#   tags = {
#     Terraform   = "true"
#     Environment = "dev"
#   }
# }

# module "prowler_api" {
#   source = "../../../../modules/ecr"

#   repository_name = "prowler_api"

#   repository_read_write_access_arns = ["arn:aws:iam::585008088357:user/Brandon-m","arn:aws:ecs:us-east-1:585008088357:cluster/ecs_project" ]

#   repository_lifecycle_policy_rules = [
#       {
#         rulePriority = 1,
#         description  = "Keep last 30 images",
#         selection = {
#           tagStatus     = "tagged",
#           tagPrefixList = ["v"],
#           countType     = "imageCountMoreThan",
#           countNumber   = 30
#         },
#         action = {
#           type = "expire"
#         }
#       }
#     ]

#   tags = {
#     Terraform   = "true"
#     Environment = "dev"
#   }
# }

# module "postgres" {
#   source = "../../../../modules/ecr"

#   repository_name = "postgres"

#   repository_read_write_access_arns = ["arn:aws:iam::585008088357:user/Brandon-m","arn:aws:ecs:us-east-1:585008088357:cluster/ecs_project" ]

#   repository_lifecycle_policy_rules = [
#       {
#         rulePriority = 1,
#         description  = "Keep last 30 images",
#         selection = {
#           tagStatus     = "tagged",
#           tagPrefixList = ["v"],
#           countType     = "imageCountMoreThan",
#           countNumber   = 30
#         },
#         action = {
#           type = "expire"
#         }
#       }
#     ]

#   tags = {
#     Terraform   = "true"
#     Environment = "dev"
#   }
# }

# module "valkey" {
#   source = "../../../../modules/ecr"

#   repository_name = "valkey"

#   repository_read_write_access_arns = ["arn:aws:iam::585008088357:user/Brandon-m","arn:aws:ecs:us-east-1:585008088357:cluster/ecs_project" ]

#   repository_lifecycle_policy_rules = [
#       {
#         rulePriority = 1,
#         description  = "Keep last 30 images",
#         selection = {
#           tagStatus     = "tagged",
#           tagPrefixList = ["v"],
#           countType     = "imageCountMoreThan",
#           countNumber   = 30
#         },
#         action = {
#           type = "expire"
#         }
#       }
#     ]

#   tags = {
#     Terraform   = "true"
#     Environment = "dev"
#   }
# }