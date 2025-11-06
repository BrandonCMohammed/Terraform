variable "name" {
  description = ""
  type        = string
}

variable "cidr" {
  description = ""
  type        = string
}

variable "azs" {
  description = ""
  type        = list(string)
}

variable "private_subnets" {
  description = ""
  type        = list(string)
}

variable "public_subnets" {
  description = ""
  type        = list(string)
}

variable "database_subnets" {
  description = ""
  type        = list(string)
}

variable "database_subnet_group_name" {
  description = "The RDS DB subnet group name"
  type        = string
}

variable "enable_nat_gateway" {
  description = ""
  type        = bool
}

variable "enable_vpn_gateway" {
  description = ""
  type        = bool
} 

variable "create_igw" {
  description = "Whether to create an Internet Gateway for the VPC"
  type        = bool
  default     = true
}

variable "tags" {
  description = ""
  type        = object({
    Terraform = string
    Environment= string
  })
}