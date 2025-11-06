module "alb" {
  source = "terraform-aws-modules/alb/aws"

  name    = var.name
  vpc_id  = var.vpc_id
  subnets = var.subnets

  listeners = var.listeners

  target_groups = var.target_groups
  create_security_group = false
  security_groups = var.security_groups

  enable_deletion_protection = false
}

# resource "aws_lb_target_group" "ecs-target-group" {
#   name        = "ecs-tg"
#   port        = 80
#   protocol    = "HTTP"
#   target_type = "ip"
#   vpc_id      = var.vpc_id
#   health_check {
#     path                = "/health"      # change to your app's actual health endpoint
#     protocol            = "HTTP"         # or HTTPS if your container serves TLS directly
#     port                = "traffic-port" # default; uses container's listener port
#     healthy_threshold   = 3
#     unhealthy_threshold = 3
#     timeout             = 5
#     interval            = 30
#     matcher             = "200-399" # allows success codes in this range
#   }
# }

# resource "aws_lb_listener" "front_end" {
#   load_balancer_arn = module.alb.arn
#   port              = "80"
#   protocol          = "HTTP"
#   default_action {
#     type             = "forward"
#     target_group_arn = aws_lb_target_group.ecs-target-group.arn
#   }
# }

# Check if IF condition is needed for health check