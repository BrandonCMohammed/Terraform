variable "vpc_security_group_ids" {
  description = "List of VPC security group IDs"
  type        = list(string)
}

variable "subnet_ids" {
  description = "List of subnet IDs"
  type        = list(string)
}

# variable "db_subnet_group_name" {
#   description = "The RDS DB subnet group name"
#   type        = string
# }