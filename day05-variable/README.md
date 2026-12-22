# Task for Day 5

## Variables
- Update the Day 4 code to use variables.
- Add an input variable named `environment` with default value `staging`.
- Create `terraform.tfvars` and set `environment = "demo"`.
- Test variable precedence by passing variables in different ways: tfvars files, environment variables, defaults, etc.
- From https://developer.hashicorp.com/terraform/language/values/variables, the precedence order (highest to lowest) is:
  - `-var` and `-var-file` options on the command line
    ```bash
    terraform plan -var=environment=dev-var-option
    ```
  - Any `*.auto.tfvars` or `*.auto.tfvars.json` files in lexical order
  - The `terraform.tfvars.json` file
  - The `terraform.tfvars` file
    ```hcl
    # terraform.tfvars
    environment = "dev-var"
    ```
  - Environment variables (source: https://developer.hashicorp.com/terraform/cli/config/environment-variables)
    - Use the `TF_VAR_name` format.
      ```bash
      # Linux
      export TF_VAR_region=us-west-1
      export TF_VAR_environment=dev
      ```
      ```powershell
      # Windows
      $env:TF_VAR_region="us-west-1"
      $env:TF_VAR_environment="dev"
      ```
  - The `default` argument of the `variable` block

## Locals
- Create a local variable named `common_tags` with values `environment=dev`, `lob=banking`, `stage=alpha`, and use it in the `tags` section of `main.tf`.
- Example:
  ```hcl
  locals {
    common_tags = {
      environment = "dev-local"
      lob         = "banking"
      stage       = "alpha"
    }
  }

  # Reference values with locals.<path-of-the-local>
  ```

## Outputs
- Create an output variable to print the storage account name.
  ```hcl
  # example.id can be found in the properties of the resource block
  output "example_administrator" {
    value = azurerm_resource_group.example.id
  }

  # example.name is the resource name property
  output "storage_account_name" {
    value = azurerm_resource_group.example.name
  }
  ```
