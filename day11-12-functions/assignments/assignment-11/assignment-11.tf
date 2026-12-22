locals {
  current_time = timestamp()
  resource_name_time = formatdate("YYYYMMDD", local.current_time)
  tag_time = formatdate("DD-MM-YYYY", local.current_time)
}

variable "custom_timestamp" {
    type = string
    default = ""

    validation {
        condition = var.custom_timestamp == "" || can(formatdate(" ", var.custom_timestamp))
        error_message = "The timestamp argument requires valid syntax"
    }
}

output "demo_output" {
    value = {
        resource_name_time = local.resource_name_time
        tag_time = local.tag_time
    }
}

output "demo_custom_timestamp" {
    value = var.custom_timestamp
}