output "vpc_sg_arn" {
    value = module.vpc_sg.security_group_arn
}

output "vpc_sg_id" {
    value = module.vpc_sg.security_group_id
}

output "vpc_sg_name" {
    value = module.vpc_sg.security_group_name
}

output "vpc_ep_sg_arn" {
    value = module.vpc_ep_sg.security_group_arn
}

output "vpc_ep_sg_id" {
    value = module.vpc_ep_sg.security_group_id
}

output "vpc_ep_sg_name" {
    value = module.vpc_ep_sg.security_group_name
}

output "ecs_sg_arn" {
    value = module.ecs_sg.security_group_arn
}

output "ecs_sg_id" {
    value = module.ecs_sg.security_group_id
}

output "ecs_sg_name" {
    value = module.ecs_sg.security_group_name
}

output "rds_sg_arn" {
    value = module.ecs_sg.security_group_arn
}

output "rds_sg_id" {
    value = module.ecs_sg.security_group_id
}

output "rds_sg_name" {
    value = module.ecs_sg.security_group_name
}

output "alb_sg_arn" {
    value = module.alb_sg.security_group_arn
}

output "alb_sg_id" {
    value = module.alb_sg.security_group_id
}

output "alb_sg_name" {
    value = module.alb_sg.security_group_name
}

# output "ec2_sg_arn" {
#     value = module.ec2_sg.security_group_arn
# }

# output "ec2_sg_id" {
#     value = module.ec2_sg.security_group_id
# }

# output "ec2_sg_name" {
#     value = module.ec2_sg.security_group_name
# }

# output "ach_alb_arn" {
#     value = module.ach_alb_sg.security_group_arn
# }

# output "ach_alb_id" {
#     value = module.ach_alb_sg.security_group_id
# }

# output "ach_alb_name" {
#     value = module.ach_alb_sg.security_group_name
# }