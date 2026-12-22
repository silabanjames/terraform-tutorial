variable "prefix" {
    default = "day17"
    type = string
}

resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-rg"
  location = "Malaysia West"
}

resource "azurerm_service_plan" "asp" {
  name                = "${var.prefix}-asp"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = "S1"
}

resource "azurerm_linux_web_app" "as" {
  name                = "${var.prefix}-as"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_service_plan.asp.location
  service_plan_id     = azurerm_service_plan.asp.id

  site_config {}
}

resource "azurerm_linux_web_app_slot" "slot1" {
  name           = "${var.prefix}-staging"
  app_service_id = azurerm_linux_web_app.as.id

  site_config {}
}

resource "azurerm_app_service_source_control" "scm" {
  app_id   = azurerm_linux_web_app.as.id
  repo_url = "https://github.com/alwyslearn/awesome-terraform.git"
  branch   = "master"
}

resource "azurerm_app_service_source_control_slot" "scm-slot1" {
  slot_id  = azurerm_linux_web_app_slot.slot1.id
  repo_url = "https://github.com/alwyslearn/awesome-terraform.git"
  branch   = "appServiceSlot_Working_DO_NOT_MERGE"
}

# resource "azurerm_function_app_active_slot" "active" {
#   slot_id = azurerm_linux_web_app_slot.slot1.id
# }


