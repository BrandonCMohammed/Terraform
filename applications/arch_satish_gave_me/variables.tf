# EC2 SETUP

variable "ec2_name" {
  description = ""
  type        = string
}

variable "ec2_instance_type" {
  description = ""
  type        = string
}

variable "ec2_ami" {
  description = ""
  type        = string
}

variable "ec2_vpc_security_group_ids" {
  description = ""
  type        = list(string)
  default     = [""]
}

variable "ec2_subnet_id" {
  description = ""
  type        = string
}

variable "ec2_availability_zone" {
  description = ""
  type        = string
}

variable "ec2_tags" {
  description = ""
  type = object({
    Terraform   = string
    Environment = string
  })
}

