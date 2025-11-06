# Make here good for the ECS again


# module "alb" {
#   source = "../../../../modules/alb"

#   name   = "ecsAlb"
#   vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id

#   subnets = data.terraform_remote_state.vpc.outputs.vpc_public_subnets

#   # listeners = {
#   #   to_ecs = {
#   #     port     = 3000
#   #     protocol = "HTTP"

#   #     # forward = {
#   #     #   target_group_key = "ecs-tg"
#   #     # }

#   #     forward = {
#   #       target_group_key = "ecs-tg"
#   #     }
#   #   }

#   # }
#   tg-name         = "ecs-tg"
#   tg-port         = 3000
#   tg-protocol     = "HTTP"
#   tg-target_type  = "ip"

#   security_groups = [data.terraform_remote_state.sg.outputs.alb_sg_id]
# }

# module "ach_alb_ecs" {
#   source = "../../../../modules/alb"

#   name   = "ACH-EC2-Alb"
#   vpc_id = data.terraform_remote_state.vpc.outputs.vpc_id

#   subnets = data.terraform_remote_state.vpc.outputs.vpc_public_subnets

#   # listeners = {
#   #   to_ecs = {
#   #     port     = 3000
#   #     protocol = "HTTP"

#   #     # forward = {
#   #     #   target_group_key = "ecs-tg"
#   #     # }

#   #     forward = {
#   #       target_group_key = "ecs-tg"
#   #     }
#   #   }

#   # }
#   tg-name         = "ecs-tg"
#   tg-port         = 3000
#   tg-protocol     = "HTTP"
#   tg-target_type  = "ip"

#   security_groups = [data.terraform_remote_state.sg.outputs.alb_sg_id]
# }
