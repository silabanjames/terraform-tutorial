# Task for Day8


Meta Argument -> a class of arguments to controll Terraform creates and manages infrastructures:
- `depends_on`
- `count`
- `for_each`
- `provides`
- `lifecycle`

Current task:
- create azure storage account and implement `count` and `for_each`

- create list and map variable

- use `for` loop to print the name of name of storage accounts after been created
```
# output.tf

output "rgname" {
    value = azurerm_resource_group.example[*].name
}

output "storage_name" {
  value = [for i in azurerm_storage_account.example: i.name]
}
```


Another example of `for` loop:

- unique form: `k => "${v}-${var.env}`. This is when the key set in the loop.
Example :
```
variable "env" {
  default = "production"
}

variable "base_tags" {
  default = {
    Owner      = "DevOps"
    CostCenter = "123"
  }
}
```

```
resource "aws_s3_bucket" "example" {
  bucket = "my-company-bucket"

  tags = {
    # You can see, in terraform, `key` and `value` are set in loop
    for k, v in var.base_tags : k => "${v}-${var.env}"
  }
}
```


In raw terraform, it will be look like this: 
```
resource "aws_s3_bucket" "example" {
  bucket = "my-company-bucket"

  # Hasil akhir "raw" setelah diproses oleh Terraform:
  tags = {
      Owner      = "DevOps-production"
      CostCenter = "123-production"
    }
}
```