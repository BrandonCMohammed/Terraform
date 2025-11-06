variable "name" {
    type = string
}

variable "visibility_config" {
    type = object({
        cloudwatch_metrics_enabled = bool
        metric_name               = string
        sampled_requests_enabled   = bool
    })
}
