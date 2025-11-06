variable "aws_network_interface_subnet_id" {
  description = ""
  type        = string
}

variable "aws_network_interface_private_ips" {
  description = ""
  type        = list(string)
}

variable "aws_network_interface_security_groups" {
  description = ""
  type        = list(string)
}

variable "ec2_instance_id" {
  description = ""
  type        = string
}

