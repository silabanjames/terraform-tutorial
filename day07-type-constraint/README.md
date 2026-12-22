# Task for Day7

Using the files from previous task, understand the use that below type constaint
- Name: environtment, type=string
```
variable "environment" {
    type = string
    description = "the env type"
    default = "staging"
}
```

- Name: storage-disk, type=number
```
variable "storage_disk" {
    type = number
    description = "the storage disk size of os"
    default = 80
  
}
```

- Name: is_delete, type=boolean
```
variable "is_delete" {
  type = bool
  description = "the default behavior to os disk upon vm termination"
  default = true
}
```

- Name: allowed_vm_sizes, type=list(string)
```
variable "allowed_locations" {
    type = list(string)
    description = "list of allowed locations"
    default = [ "West Europe", "North Europe" , "East US" ]
}
```

- Name: resource_tags, type=map(string)
```
variable "resource_tags" {
    type = map(string)
    description = "tags to apply to the resources"
    default = {
      "environment" = "staging"
      "managed_by" = "terraform"
      "department" = "devops"
    }  
}
```

- Name: vm_config, type=object({...})
```
type = object({
    size        = string
    publisher   = string
    offer       = string
    sku         = string
    version     = string
})
```

- Name: network_config, type=tuple([string, string, number])
```
variable "network_config" {
  type        = tuple([string, string, number])
  description = "Network configuration (VNET address, subnet address, subnet mask)"
  default     = ["10.0.0.0/16", "10.0.2.0", 24]
}
```


*Additional: to check which resources will be created, we can use this command
```
terraform plan | grep -i "will be created"
```

in windows, the command will be like this:
```
terraform plan | Select-String "will be created" 
```