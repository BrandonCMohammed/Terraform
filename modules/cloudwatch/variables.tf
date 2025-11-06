variable "create_log_name" {
    type = string
    default = ""
}

variable "create_log_group" {
    type = bool
    default = true
}

variable "name_log_stream" {
    type = string
    default = ""
}

variable "create_log_stream" {
    type = bool
    default = true
}