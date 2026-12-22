locals {
  default_tags = {
    company    = "TechCorp"
    managed_by = "terraform"
  }
  environment_tags = {
    environment  = "production"
    cost_center = "cc-123"
  }
  combination_tags = merge(local.default_tags, local.environment_tags)
}

resource "azurerm_resource_group" "example" {
  name     = "example"
  location = "West Europe"
  managed_by = local.combination_tags.managed_by
  tags = {
    environemnt = local.combination_tags.environment
  }
}