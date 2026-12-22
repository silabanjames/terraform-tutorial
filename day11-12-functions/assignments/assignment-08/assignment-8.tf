variable "target_path" {
    type = list(string)
    default = [ "./config/main.tf", "./config/variables.tf" ]
}

locals {
  path_status = {
    for path in var.target_path: path => {
        dirname = dirname(path)
        status = fileexists(path) ? "VALID" : "MISSING"
    }
  }
}

output "demo_status" {
    value = local.path_status
}