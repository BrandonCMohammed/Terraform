variable "identifier" {
  description = ""
  type        = string
}

variable "engine" {
  description = ""
  type        = string
}

variable "engine_version" {
  description = ""
  type        = string
}

variable "instance_class" {
  description = ""
  type        = string
  default = null

}

variable "engine_mode" {
  description = "The database engine mode. Valid values: `provisioned`, `serverless`, `parallelquery`, `global`, `multimaster`"
  type        = string
  default     = "provisioned"
  
}

variable "allocated_storage" {
  description = ""
  type        = string
}

variable "multi_az" {
  description = ""
  type        = bool
}

# variable "db_name" {
#   description = ""
#   type        = string
# }

variable "username" {
  description = ""
  type        = string
}

variable "password" {
  description = ""
  type        = string
}

variable "vpc_security_group_ids" {
  description = ""
  type        = list(string)
}

variable "subnet_ids" {
  description = ""
  type        = list(string)
}

variable "major_engine_version" {
  description = ""
  type        = string
  default = null
  
}

variable "family" {
  description = ""
  type        = string
  default = null
}

variable "storage_encryption" {
  description = ""
  type        = bool
}

variable "port" {
  description = ""
  type        = number
}

# variable "db_subnet_group_name" {
#   description = ""
#   type        = string
# }

# variable "kms_key_id" {
#   description = ""
#   type        = string
# }

# variable "maintenance_window" {
#   description = ""
#   type        = string
# }

# variable "backup_window" {
#   description = ""
#   type        = string
# }

# variable "enabled_cloudwatch_logs_exports" {
#   description = ""
#   type        = list(string)
# }

# variable "create_cloudwatch_log_group" {
#   description = ""
#   type        = bool
# }

# variable "backup_retention_period" {
#   description = ""
#   type        = number
# }

# variable "skip_final_snapshot" {
#   description = ""
#   type        = bool
# }

# variable "deletion_protection" {
#   description = ""
#   type        = bool
# }

# variable "performance_insights_enabled" {
#   description = ""
#   type        = bool
# }

# variable "performance_insights_retention_period" {
#   description = ""
#   type        = number
# }

# variable "create_monitoring_role" {
#   description = ""
#   type        = bool
# }

# variable "monitoring_interval" {
#   description = ""
#   type        = number
# }