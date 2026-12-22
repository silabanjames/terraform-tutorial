variable "backup_name" {
    type = string
    default = "daily_backup"
    
    validation {
      condition = endswith(var.backup_name, "_backup")
      error_message = "The value need to be ended by '_backup' string"
    }
}

variable "backup_credential" {
    type = string
    default = "xyz123"
}

output "demo_backup_credential" {
  value = sensitive(var.backup_credential)
}