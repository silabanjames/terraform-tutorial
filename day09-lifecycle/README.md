# Task for Day09 - Lifecycle

- implement `create_before_destory` in the storage account and test it by updating the name of storage account. The newer resource should be created first and then the existing resource should be destroy.
    - implement strorage account with implementing `storage_account_name` = ["techtutorials11", "techtutorial12"]
    - implement lifecycle in `azurerm_storage_account` resource block. in this example, we will use `count` for the loop
    ```
    resource "azurerm_storage_account" "example" {
        count = length(var.storage_account_name)
        ...
        lifecycle {
            create_before_destroy = true
        }
    }
    ```

    - change the value of storage account with implementing new value of `storage_account_name` = ["techtutorials13", "techtutorial13"]
    - apply the configuration
    - see the order of the log. We can find that  
    ```
    azurerm_storage_account.example[1]: Creating...
    azurerm_storage_account.example[0]: Creating...
    azurerm_storage_account.example[0]: Creation complete after 26s [id=/subscriptions/a09e5416-0f29-4e07-a27b-3b81010e6ab5/resourceGroups/staging-resources/providers/Microsoft.Storage/storageAccounts/techtutorials11staging]
    azurerm_storage_account.example[0] (deposed object c20a6486): Destroying... [id=/subscriptions/a09e5416-0f29-4e07-a27b-3b81010e6ab5/resourceGroups/staging-resources/providers/Microsoft.Storage/storageAccounts/techtutorials13staging]
azurerm_storage_account.example[0]: Destruction complete after 2s
    azurerm_storage_account.example[1]: Creation complete after 29s [id=/subscriptions/a09e5416-0f29-4e07-a27b-3b81010e6ab5/resourceGroups/staging-resources/providers/Microsoft.Storage/storageAccounts/techtutorial12staging]
azurerm_storage_account.example[1] (deposed object 8b001348): Destroying... [id=/subscriptions/a09e5416-0f29-4e07-a27b-3b81010e6ab5/resourceGroups/staging-resources/providers/Microsoft.Storage/storageAccounts/techtutorial14staging]
azurerm_storage_account.example[1]: Destruction complete after 2s
    ``` 
    - as you can see, the log will show the creation process first and after that continue with the destrcution.

    Notes:
    We can't use `create_before_destroy` lifecycle in `for_each` lifecycle. Terraform define the resource based on `<RESOURCE_TYPE>.<RESOURCE_NAME>[<KEY_FOR_EACH>]. If we change the key, Terraform will recognize it as different resource. But, in count (or if we use list), since the key will be the index (0, 1, 2, ...), whenever we change the value, Terraform will see it as the same resource because of the key (index) is still the same.

    This lifecycle also can be implied when there is a change for a single resource that need to be recreated.


- implement `ignore_changes` lifecycle in the resource group and update the resource group name, apply the changes.
    - write `ignore_changes` lifecycle in `azurerm_resource_group`, where we put `environment` argument in it
    ```
    resource "azurerm_resource_group" "example" {
        tags = {
            environment = "${var.environment}-test"
        }

        lifecycle {
            ignore_changes = [ tags ]
        }
    }
    ```
    - now, whenever `tag` value changes in actual state or event in terraform code, it will never do adjustment or update.



- implement `replace_trigger_by`



- implement `prevent_destroy` lifecycle in the storage account and update the storage account name and apply the changes. it will give error whenever the resource will be removed. 
    - in `azurerm_storage_account`,

- Create a custom condition that prevent the creation of resources in the location Canada Central, it should through and error if we used Canada Central as the resource location
    - Precondition -> validatoin check by Terraform whether it is as per the rules in lifecycle or not
    - Postcondition -> checking that waits until the Cloud API give response back and makes sure that post condition is satisfied or not

    - in this example, we will add `precondition` lifecycle in `azurerm_resource_group` resource. It will check if the location is align with predifined-location
    ```
    resource "azurerm_resource_group" "example" {
        ...
        location = var.location

        precondition {
            condition = contains(var.allowed_locations, var.location)
            error_message = "Please enter a valid location!"
        }
    }
    ``` 

    - Set the value of var.allowed_locations=[ "West Europe", "North Europe" , "East US" ] and var.location="Indonesia Cetral", it will show error
    ```
     Error: Resource precondition failed
    │ 
    │   on main.tf line 16, in resource "azurerm_resource_group" "example":
    │   16:       condition = contains(var.allowed_locations, var.location)
    │     ├────────────────
    │     │ var.allowed_locations is list of string with 3 elements
    │     │ var.location is "Indonesia Central"
    │ 
    │ Please enter a valid location!
    ```

    - if you set 