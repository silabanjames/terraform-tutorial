# Task for Day6

Using the files from previous task, devide the entire folder structure into seperate files such as
- backend.tf
- provider.tf
- resource-group.tf
- storage-account.tf
- local.tf
- variables.tf
- terraform.tfvars
- output.tf

When we apply the configuration, the resources will be executed alphabetical if we don't declare the dependency. The depedency can be declared implicit and explicit. 

Implicit way can be done by assign value from other resource
```
resource "azurerm_storage_account" "example" {
    ...
    resource_group_name      = azurerm_resource_group.example.name
    location                 = azurerm_resource_group.example.location
    ...
}
``` 

Explicit way can be done by this way
```
resource "azure_storage_account" "example" {
    ...

    depends_on = [ azure_resource_group.example ]
}
```