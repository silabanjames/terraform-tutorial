locals {
  input = "80,443,8080,3306"
  formatted_ports = split(",", local.input)

  # Result: hasilny adalah list of map
  nsg_rules = [
    for port in local.formatted_ports: {
        name = "port-${port}"
        port = port
        description = "Alllowed traffic on port: ${port}"
    }
  ]
}

output "demo_test" {
    value = "port-${join("-port-", split(",", local.input))}"
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "West Europe"
}

resource "azurerm_network_security_group" "example" {
  name                = "acceptanceTestSecurityGroup1"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  dynamic "security_rule" {
    for_each = local.nsg_rules
    content {
        name                       = security_rule.key
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = security_rule.value.port
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        description                = security_rule.value.description
    }
  }

  tags = {
    environment = "Production"
  }
}