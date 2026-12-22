# Task for Day 11 & 12

## Console Command
Practice these fundamental commands in terraform console before starting the assignments:
```
# Basic String Manipulation
lower("HELLO WORLD")
max(5, 12, 9)
trim("  hello  ")
chomp("hello\n")
reverse(["a", "b", "c"])
```

## Assignment 1: Project Naming Convention
### Function Focus: `lower`, `replace`
**Scenario**: Your company requires all resource names to be lowercase and replace spaces with hyphens
**Input**:
```
"Project ALPHA Resource"
```

**Required Ouput**
```
"project-alpha-resource"
```

**Implementation**
```
lower(replace("Project ALPHA Resource", " ", "-"))
```

## Assignment 2: Project Naming Convention
### Function Focus: `merge`
**Scenario**: You need to combine default company tags with environment-specific tags.
**Input**
```
# Default tags
{
    company    = "TechCorp"
    managed_by = "terraform"
}

# Environment tags
{
    environment  = "production"
    cost_center = "cc-123"
}
```


**Task**:
1. Create locals for both tag sets
2. Merge them using the appropriate function
3. Apply them to a resource group
4. Create an output to display the combined tags

**Implementation**
```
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
```

## Assignment 3: Storage Account Naming
### Function Focus: `substr`
**Scenario:** Azure storage account names must be less than 24 characters and use only lowercase letters and numbers.

**Input:**
```
"projectalphastorageaccount"
```

**Requirements:**
- Maximum length: 23 characters
- All lowercase
- No special characters

**Tasks:**
1. Create a function to process the storage account name
2. Ensure it meets Azure requirements
3. Apply it to a storage account resource
4. Add validation to prevent invalid names

**Implementation:**
```
locals {
  input = "nataexamplestorageaccount"
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "West Europe"
}

resource "azurerm_storage_account" "example" {
  name                     = lower(substr(local.input, 0, 23))
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "staging"
  }
}
```

## Assignment 4: Network Security Group Rules
### Function Focus: `split`, `join`

**Scenario:** Transform a comma-separated list of ports into a specific format for documentation.

**Input:**
```
"80,443,8080,3306"
```

**Required Output**
```
"port-80-port-443-port-8080-port-3306"
```

**Task:**
1. Create a variable for the port list
2. Transform it using appropriate functions
3. Create an output with the formatted result
4. Add validation for port numbers

**Implementation:**
```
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
```

## Assignment 5: Resource Lookup
### Function Focus: `lookup`

**Scenario:** Implement environment configuration mapping with fallback values.

**Input:**
```
environments = {
    dev = {
        instance_size = "small"
        redundancy    = "low"
    }
    prod = {
        instance_size = "large"
        redundancy    = "high"
    }
}
```

**Task:**
1. Create the environments map
2. Implement lookup with fallback
3. Create outputs for the configuration
4. Handle invalid environment name

**Implementation:**
```
locals {
  environment = {
    dev = {
        instance_size = "small"
        redundancy    = "low"
    }
    prod = {
        instance_size = "large"
        redundancy    = "high"
    }
  }
  environment_list = [for k, v in local.environment: k]
}

variable "vm_env" {
    type = string
    description = "environment for VM"
    default = "dev"

    validation {
        condition = contains(local.environment_list, var.vm_env)
        error_message = "The value is not as specified"
    }
}

output "demo_env_dev_lookup" {
    value = lookup(local.environment, "dev", "staging")
    # Output: 
    # {
    #   + instance_size = "small"
    #   + redundancy    = "low"
    # }
}

output "demo_env_test_lookup" {
    value = lookup(local.environment, "test", "staging")
    # Output:
    # "staging"
}
```

## Assignment 6: VM Size Validation
### Function Focus: `length`, `contains`

**Scenario:** Implement validation rules for VM sizes.

**Requirements:**
1. Length between 2 and 20 characters
2. Must contain 'standard'

**Test Cases:**
```
Valid:    "standard_D2s_v3"
Invalid:  "basic_A0"
Invalid:  "standard_D2s_v3_extra_long_name"
```

**Task:**
1. Create a variable for VM size
2. Implement both validation rules
3. Test with various inputs
4. Create helpful error messages

**Implementation:**
```
variable "vm_size" {
    type = string
    default = "standard_D2s_v3"
    # default = "basic_A0" # TEST CASE ERROR 1
    # default = "standard_D2s_v3_extra_long_name" # TEST CASE ERROR 2

    validation {
      condition = contains(split("_", lower(var.vm_size)), "standard")
      error_message = "The value need to contain 'standard' text"
    }

    validation {
      condition = length(var.vm_size) >= 2 && length(var.vm_size) <= 20
      error_message = "The value length must be between 2 until 20"
    }
}
```

## Assignment 7: Backup Configuration
### Function Focus: `endswith`, `sensitive`

**Scenario:** Create a secure backup configuration handler.

**Input:**
```
backup_name = "daily_backup"
credential  = "xyz123" # Should be sensitive
```

**Requirements:**
1. Name must end with '_backup'
2. Credentials must be marked sensitive
3. Handle validation failures

**Task:**
1. Create variables for both inputs
2. Implement proper validation
3. Handle sensitive data correctly
4. Create secure outputs

**Implementation:**
```
variable "backup_name" {
    type = string
    default = "daily_backup"
    
    validation {
      condition = endswith(var.backup_name, "_backup")
      error_message = "The value need to be ended by '_backup' string"
    }
}

variable "backup_credential" {
    type = string
    default = "xyz123"
}

output "demo_backup_credential" {
  value = sensitive(var.backup_credential)
}
```

## Assignment 8: File Path Processing
### Functions Focus: `fileexists`, `dirname`

**Scenario:** Validate Terraform configuration file paths.

**Paths to Validate:**
```
./configs/main.tf
./configs/variables.tf
```

**Task**
1. Create path validation function
2. Extract directory names
3. Handle missing files
4. Create status outputs

**IMPLEMENTATION:**
```
variable "target_path" {
    type = list(string)
    default = [ "./config/main.tf", "./config/variables.tf" ]
}

locals {
  path_status = {
    for path in var.target_path: path => {
        dirname = dirname(path)
        status = fileexists(path) ? "VALID" : "MISSING"
    }
  }
}

output "demo_status" {
    value = local.path_status
}
```

## Assignment 9: Resource Set Management
### Functions Focus: `toset`, `concat`

**Scenario:** Manage unique resource locations.

**Input:**
```
user_locations    = ["eastus", "westus", "eastus"]
default_locations = ["centralus"]
```

**Tasks:**
1. Combine location lists
2. Remove duplicates
3. Create location validation
4. Output unique locations

**Implementation:**
```
variable "user_locations" {
    type = list(string)
    default = ["eastus", "westus", "eastus"] 
}

variable "default_location" {
    type = list(string)
    default = [ "centralus" ]
}

variable "location" {
    type = string
    default = "malaysiawest"

    validation {
      condition = contains(toset(concat(var.user_locations, var.default_location)), var.location)
      error_message = "Location is not in the option."
    }
}

output "demo_location" {
    value = toset(concat(var.user_locations, var.default_location))
}
```

## Assignment 10: Cost Calculation
### Functions Focus: `abs`, `max`

**Scenario:** Process monthly infrastructure costs.

**Input:**
```
monthly_costs = [-50, 100, 75, 200]
```

**Required:**

1. Convert negative values to positive
2. Find maximum cost
3. Calculate averages

**Tasks:**
1. Create cost processing function
2. Handle negative values
3. Calculate statistics
4. Create cost report output

**Implementation:**
```
variable "monthly_costs" {
    type = list(number)
    default = [-50, 100, 75, 200]
}

locals {
    report = {
        positive_values = [for num in var.monthly_costs: abs(num)]
        maximum_cost = max(var.monthly_costs...)
        average = sum(var.monthly_costs) / length(var.monthly_costs)
    }
}

output "demo_report" {
    value = local.report
}
```

## Assignment 11: Timestamp Management
### Functions Focus: `timestamp`, `formatdate`

**Scenario:** Generate formatted timestamps for different purposes.

**Required Formats:**
```
Resource Names: YYYYMMDD
Tags: DD-MM-YYYY
```

**Tasks:**
1. Create timestamp generation
2. Format for different uses
3. Implement validation
4. Create formatted outputs

**Implementation:**
```
locals {
  current_time = timestamp()
  resource_name_time = formatdate("YYYYMMDD", local.current_time)
  tag_time = formatdate("DD-MM-YYYY", local.current_time)
}

variable "custom_timestamp" {
    type = string
    default = ""

    validation {
        condition = var.custom_timestamp == "" || can(formatdate(" ", var.custom_timestamp))
        error_message = "The timestamp argument requires valid syntax"
    }
}

output "demo_output" {
    value = {
        resource_name_time = local.resource_name_time
        tag_time = local.tag_time
    }
}

output "demo_custom_timestamp" {
    value = var.custom_timestamp
}
```

## Assignment 12: File Content Handling
### Functions Focus: `file`, `sensitive`

**Scenario:** Securely handle configuration file content.

**Requirements:**
1. Read from config.json
2. Mark content as sensitive
3. Handle file errors
4. Validate JSON structure

**Tasks:**
1. Implement secure file reading
2. Add error handling
3. Validate file content
4. Create secure outputs

**Implementation:**
```
variable "file_path" {
    type = string

    validation {
      condition = fileexists(var.file_path)
      error_message = "The file is not exist"
    }

    validation {
      condition = can(jsondecode(file(var.file_path)))
      error_message = "The value is not JSON"
    }
}

locals {
  file = file(var.file_path)
}

output "demo_file_nonsensitive" {
    value = local.file
}

output "demo_file_sensitive" {
    value = sensitive(local.file)
}
```