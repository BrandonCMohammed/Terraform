# vpc SETUP
# variable "vpc_name" {
#   description = ""
#   type        = string
#   default = module.project1_vpc.vpc_name
# }

# variable "vpc_cidr" {
#   description = ""
#   type        = string
#   default = module.project1_vpc.vpc_cidr
# }

# variable "vpc_azs" {
#   description = ""
#   type        = list(string)
#   default = module.project1_vpc.vpc_azs
# }

# variable "vpc_private_subnets" {
#   description = ""
#   type        = list(string)
#   default = module.project1_vpc.vpc_private_subnets
# }

# variable "vpc_public_subnets" {
#   description = ""
#   type        = list(string)
#   default = module.project1_vpc.public_subnets

# }

# variable "vpc_enable_nat_gateway" {
#   description = ""
#   type        = bool
#   default = module.project1_vpc.vpc_enable_nat_gateway
# }

# variable "vpc_enable_vpn_gateway" {
#   description = ""
#   type        = bool
#   default = module.project1_vpc.vpc_enable_nat_gateway

# }

# variable "vpc_tags" {
#   description = ""
#   type        = object({
#     Terraform = string
#     Environment= string
#   })
# }

# EC2 SETUP

variable "ec2_name" {
  description = ""
  type        = string
  default = ""

}

variable "ec2_instance_type" {
  description = ""
  type        = string
  default = ""

}

variable "ec2_ami" {
  description = ""
  type        = string
  default = ""
}

variable "ec2_vpc_security_group_ids" {
  description = ""
  type        = list(string)
  default = []
}

variable "ec2_subnet_id" {
  description = ""
  type        = string
  default = ""

}

variable "ec2_availability_zone" {
  description = ""
  type        = string
  default = ""

}

variable "ec2_tags" {
  description = ""
  type = object({
    Terraform   = string
    Environment = string
  })
  default = {
    Terraform   = ""
    Environment = ""
  }
}


