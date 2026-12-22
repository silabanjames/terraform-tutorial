variable "vm_size" {
    type = string
    default = "standard_D2s_v3"
    # default = "basic_A0" # TEST CASE ERROR 1
    # default = "standard_D2s_v3_extra_long_name" # TEST CASE ERROR 2

    validation {
      condition = contains(split("_", lower(var.vm_size)), "standard")
      error_message = "The value need to contain 'standard' text"
    }

    validation {
      condition = length(var.vm_size) >= 2 && length(var.vm_size) <= 20
      error_message = "The value length must be between 2 until 20"
    }
}