# Task for Day 13

## 1. Create RG, VNet, dan Subnet from Azure Portal / CLI

## 2. Create different RG, VM, and NIC with Terraform
- Create RG with the same location with the Point.1 RG with Azure Portal
    - name the RG as 'rg-shared-day-13'
    - name the vnet as 'vnet-shared'
    - name the subnet as 'subnet-shared'

- Attached VM and NIC that is created by Terraform with VNet and Subnet from Point.1.
    - get the data of the RG, VNet, and Subnet with `data` block
    ```
    data "azurerm_resource_group" "rg-shared" {
        name = "rg-shared-day-13"
    }

    data "azurerm_virtual_network" "vnet-shared" {
        name = "vnet-shared"
        resource_group_name = data.azurerm_resource_group.rg-shared.name
    }

    data "azurerm_subnet" "subnet-shared" {
        name = "subnet-shared"
        resource_group_name = data.azurerm_resource_group.rg-shared.name
        virtual_network_name = data.azurerm_virtual_network.vnet-shared.name
    }
    ```

    - Create new RG, different from the previous
    ```
    resource "azurerm_resource_group" "example" {
    name     = "${var.prefix}-rg"
    location = "Malaysia West"
    }
    ```

    - Create NIC with refer to RG that is created from terraform, but the Subnet refer to previous subnet created from Portal, by getting the id of subnet from `data` block
    ```
    resource "azurerm_network_interface" "main" {
        name                = "${var.prefix}-nic"
        location            = azurerm_resource_group.example.location
        resource_group_name = azurerm_resource_group.example.name

        ip_configuration {
            name                          = "testconfiguration1"
            subnet_id                     = data.azurerm_subnet.subnet-shared.id
            private_ip_address_allocation = "Dynamic"
        }
    }
    ```

    - create new VM that is refere to the RG and NIC that is created from terraform
    ```
    resource "azurerm_virtual_machine" "main" {
        name                  = "${var.prefix}-vm"
        location              = azurerm_resource_group.example.location
        resource_group_name   = azurerm_resource_group.example.name
        network_interface_ids = [azurerm_network_interface.main.id]
        vm_size               = "Standard_DS1_v2"

        # Uncomment this line to delete the OS disk automatically when deleting the VM
        delete_os_disk_on_termination = true

        # Uncomment this line to delete the data disks automatically when deleting the VM
        # delete_data_disks_on_termination = true

        storage_image_reference {
            publisher = "Canonical"
            offer     = "0001-com-ubuntu-server-jammy"
            sku       = "22_04-lts"
            version   = "latest"
        }
        storage_os_disk {
            name              = "myosdisk1"
            caching           = "ReadWrite"
            create_option     = "FromImage"
            managed_disk_type = "Standard_LRS"
        }
        os_profile {
            computer_name  = "hostname"
            admin_username = "testadmin"
            admin_password = "Password1234!"
        }
        os_profile_linux_config {
            disable_password_authentication = false
        }
        tags = {
            environment = "staging"
        }
    }
    ```

    - do `terraform plan`. Now, when all the resources have been created, we can check the NIC resource subnet refer to the subnet that we created from the portal.
