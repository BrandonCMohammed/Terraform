# module "Paycorp_DB" {
#   source                 = "../../modules/rds"

#   identifier             = "paycorp-db"

#   engine               = "sqlserver-ex"
#   engine_version       = "15.00"
#   family               = "sqlserver-ex-15.0" # DB parameter group
#   major_engine_version = "15.00"             # DB option group
#   instance_class       = "db.t3.large"

#   allocated_storage     = 20
#   multi_az               = false
#   username               = "paycorpadmin"
#   password               = "paycorpadmin"
#   vpc_security_group_ids = var.vpc_security_group_ids
#   subnet_ids             = var.subnet_ids
#   storage_encryption     = false
#   port = 1443
#   db_subnet_group_name = var.db_subnet_group_name
# }

module "Paycorp_Web" {
  source                 = "../../modules/ec2"
  name                   = "paycorp-web"
  ami                    = "ami-08a6efd148b1f7504"
  instance_type          = "t2.micro"
  availability_zone      = var.availability_zone[0]
  subnet_id              = var.subnet_ids[0]
  vpc_security_group_ids = var.vpc_security_group_ids
  tags = {
    Environment = "Production"
    Application = "Paycorp"
  }
}

# module "Waf" {
#   source = "../../modules/waf"
#   name = "paycorp-waf"
#   visibility_config = {
#     cloudwatch_metrics_enabled = false
#     metric_name                = "paycorp-waf"
#     sampled_requests_enabled   = false
#   }
# }

module "ALB" {
  source = "../../modules/alb"
  name   = "paycorp-alb"
  vpc_id = var.vpc_id

  subnets = var.subnet_ids
  # tg-name         = "ec2-tg"
  # tg-port         = 3000
  # tg-protocol     = "HTTP"
  # tg-target_type  = "instance"
  listeners = {
    http = {
      port     = 80
      protocol = "HTTP"
      forward = {
        target_group_key = "ACH_EC2"
      }
    }
  }

  target_groups = {
    ACH_EC2 = {
      name        = "achEc2"
      protocol    = "HTTP"
      port        = 80
      target_type = "instance"
      target_id   = module.Paycorp_Web.ec2_id
      health_check = {
        enabled             = true
        path                = "/health" # the endpoint to check
        interval            = 30        # seconds between checks
        timeout             = 5         # seconds to wait for a response
        healthy_threshold   = 3         # consecutive successes before healthy
        unhealthy_threshold = 2         # consecutive failures before unhealthy
        matcher             = "200-299" # status codes considered healthy
      }
    }
  }

  security_groups = [var.alb_security_group_id]
}
