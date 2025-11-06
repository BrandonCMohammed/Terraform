variable "repository_name" {
  description = ""
  type        = string
}

variable "repository_read_write_access_arns" {
  description = ""
  type        = any
}

# variable "repository_lifecycle_policy" {
#   description = ""
#   type = list(object({
#     rulePriority = number,
#     description  = string,
#     selection = object({
#       tagStatus     = string,
#       tagPrefixList = list(string),
#       countType     = string,
#       countNumber   = number
#     }),
#     action = object({
#       type = string
#     })
#   }))
# }

variable "repository_lifecycle_policy_rules" {
  description = ""
  type = list(object({
    rulePriority = number,
    description  = string,
    selection = object({
      tagStatus     = string,
      tagPrefixList = list(string),
      countType     = string,
      countNumber   = number
    }),
    action = object({
      type = string
    })
  }))
}

variable "tags" {
  description = ""
  type = object({
    Terraform    = string
    Environment = string
  })
}
