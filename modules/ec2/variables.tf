# Basic setup of EC2
variable "name" {
  description = ""
  type        = string
}

variable "ami" {
  description = ""
  type        = string
}

variable "instance_type" {
  description = ""
  type        = string
}

variable "availability_zone" {
  description = ""
  type        = string
}

variable "subnet_id" {
  description = ""
  type        = string
}

variable "vpc_security_group_ids" {
  description = ""
  type        = list(string)
  default     = []
}


variable "tags" {
  description = ""
  type = object({
  })
  default = {
    Terraform   = ""
    Environment = ""

  }

}
