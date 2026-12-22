resource "azurerm_resource_group" "example" {
  name     = "${var.environment}-resources"
  location = var.location

  tags = {
    environment = "${var.environment}-tes"
  }

  lifecycle {
    # create_before_destroy = true
    # ignore_changes = [ 
    #   tags
    # ]

    precondition {
      condition = contains(var.allowed_locations, var.location)
      error_message = "Please enter a valid location!"
    }
  }
}

resource "azurerm_storage_account" "example" {
  # for_each = var.storage_account_name
  count = length(var.storage_account_name)

  # name                   = "${each.value}${var.environment}"
  name                     = "${var.storage_account_name[count.index]}${var.environment}"
  # name                     = "techtutorials11" 

  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
  }

  # account_kind = "BlobStorage"

  lifecycle {
    # create_before_destroy = true
    replace_triggered_by = [ azurerm_resource_group.example.id]
  }
}