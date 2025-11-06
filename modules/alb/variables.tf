variable "name" {
  description = ""
  type        = string
}

variable "vpc_id" {
  description = ""
  type        = string
}

variable "subnets" {
  description = ""
  type        = list(string)
}

variable "listeners" {
  description = ""
  type        = any
}

variable "security_groups" {
  description = ""
  type        = list(string)
}

variable "target_groups" {
  description = ""
  type        = any
}

# variable "tg-name" {
#   description = ""
#   type        = string
# }

# variable "tg-port" {
#   description = ""
#   type        = number
# }

# variable "tg-protocol" {
#   description = ""
#   type        = string
# }

# variable "tg-target_type" {
#   description = ""
#   type        = string
# }