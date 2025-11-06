module "ecs" {
  source = "../../../../applications/ecs_project"

  cluster_name = var.cluster_name
  cluster_configuration = {
    execute_command_configuration = {
      logging = "OVERRIDE"
      log_configuration = {
        cloud_watch_log_group_name = "/aws/ecs"
      }
    }
  }

  fargate_capacity_providers = var.fargate_capacity_providers

  services = {
    prowler = {
      cpu    = 1024
      memory = 4096

      #   Container Definitions
      # Add all the images here as different containers in the same task definition
      container_definitions = {
        # ui = {
        #   cpu           = 512
        #   memory        = 1024
        #   essential     = true
        #   desired_count = 1
        #   # image         = "585008088357.dkr.ecr.us-east-1.amazonaws.com/prowler_ui:stable"
        #   image = "585008088357.dkr.ecr.us-east-1.amazonaws.com/prowler_ui:latest"

        #   # dependencies = [{
        #   #   containerName = "backend_services"
        #   #   condition     = "START"
        #   # }]

        #   port_mappings = [
        #     {
        #       name          = "front_end"
        #       containerPort = 3000
        #       protocol      = "tcp"
        #     }
        #   ]

        #   enable_cloudwatch_logging = true
        #   logConfiguration = {
        #     logDriver = "awslogs"
        #     options = {
        #       awslogs-group         = "/aws/ecs/api" # existing or auto-created with proper permissions
        #       awslogs-region        = "us-east-1"
        #       awslogs-stream-prefix = "ecs"
        #     }
        #   }

        #   environment = [
        #     {
        #       name  = "AUTH_URL"
        #       value = "http://${data.terraform_remote_state.alb.outputs.dns_name}"
        #     },
        #     {
        #       name  = "NEXTAUTH_URL"
        #       value = "http://${data.terraform_remote_state.alb.outputs.dns_name}"
        #     },
        #     {
        #       name  = "AUTH_SECRET"
        #       value = "N/c6mnaS5+SWq81+819OrzQZlmx1Vxtp/orjttJSmw8="
        #     }
        #   ]

        # },
        # api = {
        #   cpu           = 512
        #   memory        = 1024
        #   essential     = true
        #   desired_count = 1
        #   # image         = "585008088357.dkr.ecr.us-east-1.amazonaws.com/prowler_ui:stable"
        #   # image = "585008088357.dkr.ecr.us-east-1.amazonaws.com/prowler_ui:latest"
        #   image = ""

        #   # dependencies = [{
        #   #   containerName = "backend_services"
        #   #   condition     = "START"
        #   # }]

        #   port_mappings = [
        #     {
        #       name          = "api"
        #       containerPort = 8080
        #       protocol      = "tcp"
        #     }
        #   ]

        #   enable_cloudwatch_logging = true
        #   logConfiguration = {
        #     logDriver = "awslogs"
        #     options = {
        #       awslogs-group         = "/aws/ecs/api/" # existing or auto-created with proper permissions
        #       awslogs-region        = "us-east-1"
        #       awslogs-stream-prefix = "ecs"
        #     }
        #   }

        #   environment = [
        #     {
        #       name  = "AUTH_URL"
        #       value = "http://${data.terraform_remote_state.alb.outputs.dns_name}"
        #     },
        #     {
        #       name  = "NEXTAUTH_URL"
        #       value = "http://${data.terraform_remote_state.alb.outputs.dns_name}"
        #     },
        #     {
        #       name  = "AUTH_SECRET"
        #       value = "N/c6mnaS5+SWq81+819OrzQZlmx1Vxtp/orjttJSmw8="
        #     }
        #   ]

        # },
        postgres = {
          cpu           = 512
          memory        = 2048
          essential     = true
          desired_count = 1
          image         = "585008088357.dkr.ecr.us-east-1.amazonaws.com/postgres:16.3-alpine3.20"
          linuxParameters = {
          tmpfs = [
            {
              containerPath = "/var/run/postgresql"
              size          = 128
              mountOptions  = ["rw", "nosuid", "nodev", "noexec", "relatime"]
            }
          ]
        }
        readonlyRootFilesystem = false
        

          # dependencies = [{
          #   containerName = "backend_services"
          #   condition     = "START"
          # }]

          port_mappings = [
            {
              name          = "postgres"
              containerPort = 5432
              protocol      = "tcp"
            }
          ]

          enable_cloudwatch_logging = true
          logConfiguration = {
            logDriver = "awslogs"
            options = {
              awslogs-group         = "/aws/ecs/postgres/" # existing or auto-created with proper permissions
              awslogs-region        = "us-east-1"
              awslogs-stream-prefix = "ecs"
            }
          }

          environment = [
            {
              name  = "POSTGRES_HOST"
              value = "postgres-db"
            },
            {
              name  = "POSTGRES_PORT"
              value = "5432"
            },
            {
              name  = "POSTGRES_ADMIN_USER"
              value = "prowler_admin"
            },
            {
              name  = "POSTGRES_ADMIN_PASSWORD"
              value = "postgres"
            },
            {
              name  = "POSTGRES_USER"
              value = "prowler"
            },
            {
              name  = "POSTGRES_PASSWORD"
              value = "postgres"
            },
            {
              name  = "POSTGRES_DB"
              value = "prowler_db"
            },
          ]

          healthCheck = {
            command  = ["CMD-SHELL", "sh -c 'pg_isready -U prowler_admin -d prowler_db'"]
            interval = 5
            retries  = 5
            timeout  = 5
          }

          


        },
        # valkey = {
        #   cpu           = 512
        #   memory        = 1024
        #   essential     = true
        #   desired_count = 1
        #   # image         = "585008088357.dkr.ecr.us-east-1.amazonaws.com/prowler_ui:stable"
        #   # image = "585008088357.dkr.ecr.us-east-1.amazonaws.com/prowler_ui:latest"
        #   image = ""

        #   # dependencies = [{
        #   #   containerName = "backend_services"
        #   #   condition     = "START"
        #   # }]

        #   port_mappings = [
        #     {
        #       name          = "valkey"
        #       containerPort = 6379
        #       protocol      = "tcp"
        #     }
        #   ]

        #   enable_cloudwatch_logging = true
        #   logConfiguration = {
        #     logDriver = "awslogs"
        #     options = {
        #       awslogs-group         = "/aws/ecs/valkey/" # existing or auto-created with proper permissions
        #       awslogs-region        = "us-east-1"
        #       awslogs-stream-prefix = "ecs"
        #     }
        #   }

        #   environment = [
        #     {
        #       name  = "AUTH_URL"
        #       value = "http://${data.terraform_remote_state.alb.outputs.dns_name}"
        #     },
        #     {
        #       name  = "NEXTAUTH_URL"
        #       value = "http://${data.terraform_remote_state.alb.outputs.dns_name}"
        #     },
        #     {
        #       name  = "AUTH_SECRET"
        #       value = "N/c6mnaS5+SWq81+819OrzQZlmx1Vxtp/orjttJSmw8="
        #     }
        #   ]

        # },
        

      }

      ephemeral_storage = {
        size_in_gib = 50
      }


      # load_balancer = {
      #   service = {
      #     target_group_arn = data.terraform_remote_state.alb.outputs.target_group_arn
      #     container_name   = "front_end"
      #     container_port   = 3000
      #   }
      # }

      security_group_rules = {
        ingress = {
          type        = "ingress"
          from_port   = 3000
          to_port     = 3000
          protocol    = "tcp"
          cidr_blocks = ["10.0.0.0/16"]
          # source_security_group_id = data.terraform_remote_state.sg.outputs.alb_sg_id
        }
        egress_all = {
          type        = "egress"
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
        }

      }
      subnet_ids = [data.terraform_remote_state.vpc.outputs.vpc_private_subnets[0]]

    },


  }

  tags = var.tags
}

#   cpu    = 1024
#   memory = 4096

#   container_definitions = {

#     back_end = {
#       cpu       = 512
#       memory    = 1024
#       essential = true
#       image     = "585008088357.dkr.ecr.us-east-1.amazonaws.com/project_2:stable"

#       port_mappings = [
#         {
#           name          = "backend"
#           containerPort = 3000
#           protocol      = "tcp"
#         }
#       ]
#     }

#   }

#   # service_connect_configuration = {
#   #   namespace = "ecs_project"
#   #   service = {
#   #     client_alias = {
#   #       port     = 3000
#   #       dns_name = "backend"
#   #     }
#   #     port_name      = "backend"
#   #     discovery_name = "backend"
#   #   }
#   # }
#   security_group_rules = {
#     ingress = {
#       type                     = "ingress"
#       from_port                = 3000
#       to_port                  = 3000
#       protocol                 = "tcp"
#       source_security_group_id = data.terraform_remote_state.sg.outputs.alb_sg_id
#     }
#     egress_all = {
#       type        = "egress"
#       from_port   = 0
#       to_port     = 0
#       protocol    = "-1"
#       cidr_blocks = ["0.0.0.0/0"]
#     }

#   }
#   subnet_ids = data.terraform_remote_state.vpc.outputs.vpc_private_subnets
# }
