variable "vpc_id" {
  default = ""
  type = string
}

variable "endpoints" {
  description = ""
  type        = any
}

variable "security_group_ids" {
  description = ""
  type        = any
}

