output "demo" {
    value = [ for count in local.nsg_rules: count.description ]
}

output "demo2" {
    value = [ for count in local.test_demo: count.priority ]
}

output "splat" {
    value = local.nsg_rules[*]
}