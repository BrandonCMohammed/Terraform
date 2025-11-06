variable "name" {
  description = ""
  type        = string
}

variable "description" {
  description = ""
  type        = string
}

variable "vpc_id" {
  description = ""
  type        = string
}

variable "ingress_cidr_blocks" {
  description = ""
  type        = list(string)
}

variable "ingress_with_cidr_blocks" {
  description = ""
  type        = list(object())
}

variable "egress_with_cidr_blocks" {
  description = ""
  type        = list(object())

}