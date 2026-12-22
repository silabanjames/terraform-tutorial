terraform {
    required_providers {
      azurerm = {
        source = "hashicorp/azurerm"
        version = "~>5.1.0"
      }
    }

    # backend "azurerm" {
    #   resource_group_name  = "tfstate-day04"
    #   storage_account_name = "day04tfpractice"
    #   container_name       = "tfstate"
    #   key                  = "dev.terraform.tfstate"
    # }

    required_version = ">=1.15.6"
}

provider "azurerm" {
    features {}
}

locals {
    common_tags = {
        environment = "dev-local"
        lob = "banking"
        stage = "alpha"
    }
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "West Europe"
}

variable "environment" {
    type = string
    description = "the env type"
    default = "staging"
}

resource "azurerm_storage_account" "example" {
  name                     = "storagetftest"
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
  }
}

output "example_administrator" {
    value = azurerm_resource_group.example.id
}
output "storage_account_name" {
    value = azurerm_resource_group.example.name
}
