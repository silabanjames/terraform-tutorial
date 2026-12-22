resource "azurerm_resource_group" "example" {
  name     = "${var.environment}-resources"
  location = var.allowed_locations[2]
}

resource "azurerm_storage_account" "example" {
  # Uncomment when using Count
  # count = length(var.storage_account_name)
  
  # Uncomment when using for_each
  for_each = var.storage_account_name

  # Uncomment when using Count
  # name                     = "${var.storage_account_name[count.index]}${var.environment}"

  # Uncomment when using for_each
  name                     = "${each.value}${var.environment}"

  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
  }
}