variable "vpc_security_group_ids" {
  description = "List of VPC security group IDs to associate with the RDS and EC2 instance"
  type        = any
}

variable "vpc_id" {
  description = "List of VPC security group IDs to associate with the RDS and EC2 instance"
  type        = any
}

variable "subnet_ids" {
  description = "List of subnet IDs for the RDS instance"
  type        = list(string)
}

variable "availability_zone" {
  description = "Availability zone for the EC2 instance"
  type        = list(string)
}

variable "db_subnet_group_name" {
  description = "Name of DB subnet group. DB instance will be created in the VPC associated with the DB subnet group. If unspecified, will be created in the default VPC"
  type        = string
}


variable "alb_security_group_id" {
  description = "Name of DB subnet group. DB instance will be created in the VPC associated with the DB subnet group. If unspecified, will be created in the default VPC"
  type        = any
}