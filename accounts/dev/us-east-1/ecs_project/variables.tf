variable "cluster_name" {
  description = ""
  type        = string
  default     = "ecs_project"
}

variable "cluster_configuration" {
  description = ""
  type        = any
  default = {
    execute_command_configuration = {
      logging = "OVERRIDE"
      log_configuration = {
        cloud_watch_log_group_name = "/aws/ecs"
      }
    }
  }
}

variable "fargate_capacity_providers" {
  description = ""
  type        = any
  default = {
    FARGATE = {
      default_capacity_provider_strategy = {
        weight = 50
      }
    }
    FARGATE_SPOT = {
      default_capacity_provider_strategy = {
        weight = 50
      }
    }
  }
}

variable "services" {
  description = ""
  type        = any
  default = {}
}

variable "tags" {
  description = ""
  type = object({
    Terraform    = string
    Environment = string
  })
  default = {
    Terraform = "Terraform"
    Environment = "Environment"
  }
}

