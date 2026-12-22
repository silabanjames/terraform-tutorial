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