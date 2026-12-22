variable "environment" {
    type = string
    description = "the env type"
    default = "staging"
}

variable "allowed_locations" {
    type = list(string)
    description = "list of allowed locations"
    default = [ "West Europe", "North Europe", "Malaysia West" ]
}

variable "location" {
  type = string
  default = "Malaysia West"
}

variable "storage_account_name" {
    # Uncomment when using `count`
    type = list(string)

    # Uncomment when using `for_each`
    # type = set(string)

    default = ["techtutorials11", "techtutorial12"]
}