variable "subnet_ids" {
  description = "List of subnet IDs for the ElastiCache cluster"
  type        = list(string)
  
}

variable "vpc_id" {
  description = "The VPC ID where the ElastiCache cluster will be deployed"
  type        = string
}

variable "vpc_security_group_ids" {
  description = "List of VPC security group IDs"
  type        = list(string)
  
}