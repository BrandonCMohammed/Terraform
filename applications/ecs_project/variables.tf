variable "cluster_name" {
  description = ""
  type        = string
}

variable "cluster_configuration" {
  description = ""
  type        = any
}

variable "fargate_capacity_providers" {
  description = ""
  type        = any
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
    Terraform = ""
    Environment = ""
  }
}

