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