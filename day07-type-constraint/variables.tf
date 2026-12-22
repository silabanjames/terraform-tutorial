variable "environment" {
    type = string
    description = "the env type"
    default = "staging"
}

variable "storage_disk" {
    type = number
    description = "the storage disk size of os"
    default = 80
}

variable "is_delete" {
    type = bool
    description = "the default behavior to os disk pon vm termination"
    default = true
}

variable "allowed_locations" {
    type = list(string)
    description = "list of allowed locations"
    default = [ "West Europe", "North Europe", "Malaysia West" ]
}

# Map Type
variable "resource_tags" {
    type = map(string)
    description = "tags to apply to the resources"
    default = {
      "environment" = "staging"
      "managed_by" = "terraform"
      "department" = "devops"
    }
}

# Tuple type
variable "network_config" {
    type = tuple([ string, string, number ])
    description = "Network configuratoin (VNET address, subnet address, subnet masl)"
    default = [ "10.0.0.0/16", "10.0.2.0", 24 ]
}

variable "allowed_vm_sizes" {
  type          = list(string)
  description   = "Allowed VM sizes"
  default       = [ "Standard_B2als_v2", "Standard_DS2_v2", "Standard_DS3_v2" ]
}

# Object type
variable "vm_config" {
    type = object({
      size      = string
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    description = "Virtual machine configuration"
    default = {
        size = "Standard_B2als_v2"
        publisher = "Canonical"
        offer =  "0001-com-ubuntu-server-jammy"
        sku = "22_04-lts"
        version = "latest"
    }
}