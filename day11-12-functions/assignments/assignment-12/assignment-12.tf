variable "file_path" {
    type = string

    validation {
      condition = fileexists(var.file_path)
      error_message = "The file is not exist"
    }

    validation {
      condition = can(jsondecode(file(var.file_path)))
      error_message = "The value is not JSON"
    }
}

locals {
  file = file(var.file_path)
}

output "demo_file_nonsensitive" {
    value = local.file
}

output "demo_file_sensitive" {
    value = sensitive(local.file)
}