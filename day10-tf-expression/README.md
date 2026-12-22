# Task for Day10

## 1. Dynamic Expression With Local Values
- use `dynamic` key, follow with the name of the argument.
- use `for_each` for the meta-argument
- to call the value, instead using `each.key` or `each.value`, we can use the argument name that is declared after `dynamic` key, like `security_rule.key` or `security_rule.value`
```
resource "azurerm_network_security_group" "example" {
    ...

    dynamic "security_rule" {
    for_each = local.nsg_rules

    content {
      name                       = security_rule.key
      priority                   = security_rule.value.priority
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }
}
```

## 2. Conditional Expression
- for this example, we can change the name of the `azure_network_security_group`:
```
resource "azurerm_network_security_group" "example" {
  name                = var.environment == "dev" ? "dev-nsg" : "stage-nsg"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  ...
}
```

- if using variables make an unexpected result, check the output of the variables first
```
output "env" {
    value = var.env
}
```

- if you find it different than your default value, it means you inject variable values from environment or from the terrafrom commmand. Check it first
```
env | grep -i env

# the output if there is the variable may be like this:
# TF_VAR_environment=commandline
```

- if the variables are in environemnt variables, and you want to unset it, do this command
```
unset TF_VAR_variable-name
```

## 3. Splat Expression
- nothing but a simplest form of for Loops

- Loop version 1:
```
# This both works for list and map type variables.
output "demo" {
    value = [ for count in local.nsg_rules: count.description ]
}
```

- if we use splat, it will return string
```
# if we using `local.nsg_rules`, the result will be map in list. 
# result : [ local.nsg_rules ]
output "splat" {
    value = local.nsg_rules[*].allow_http
}

# if we use want to specific the index, the variable type must be list. for example, we use `local.test_temo`
output "splat_list" {
    value = local.test_demo[0].descriptoin
}
```

