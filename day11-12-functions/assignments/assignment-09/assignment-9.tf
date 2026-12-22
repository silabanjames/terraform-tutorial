variable "user_locations" {
    type = list(string)
    default = ["eastus", "westus", "eastus"] 
}

variable "default_location" {
    type = list(string)
    default = [ "centralus" ]
}

variable "location" {
    type = string
    default = "malaysiawest"

    validation {
      condition = contains(toset(concat(var.user_locations, var.default_location)), var.location)
      error_message = "Location is not in the option."
    }
}

output "demo_location" {
    value = toset(concat(var.user_locations, var.default_location))
}