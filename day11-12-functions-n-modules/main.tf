# ASSIGNMENT 2
# module "assignment-2" {
#   source = "./assignments/assignment-02"
# }
# ------

# ASSIGNMENT 3
# module "assignment-3" {
#   source = "./assignments/assignment-03"
# }
# output "demo_input" {
#   value = module.assignment-3.demo_input
# }
# -----

# ASSIGNMENT 4
# module "assignment-4" {
#   source = "./assignments/assignment-04"
# }
# output "demo_input" {
#   value = module.assignment-4.demo_test
# }
# output "demo_nsg_rules" {
#   value = module.assignment-4.demo_nsg_rules
# }

# IMPORTANT TAKEAWAY:
# - for_each pada resource level harus map dan set
# - for_each pada dynamic block bisa list, map, dan set
# -----

# ASSIGNMENT 5
# module "assignment-5" {
#   source = "./assignments/assignment-05"
# }
# output "demo_env_dev_lookup" {
#   value = module.assignment-5.demo_env_dev_lookup
# }
# output "demo_env_test_lookup" {
#   value = module.assignment-5.demo_env_test_lookup
# }
# -----

# ASSIGNMENT 6
# module "assignment-6" {
#   source = "./assignments/assignment-06"
# }
# -----

# ASSIGNMENT 7
# module "assignment-7" {
#   source = "./assignments/assignment-07"

#   backup_name = "daily_backup"
#   backup_credential = "xyz123"
# }

# output "demo_backup_credential" {
#   value = module.assignment-7.demo_backup_credential
#   sensitive = true
# }
# -----

# ASSIGNMENT 8
# module "assignment-8" {
#   source = "./assignments/assignment-08"
# }

# output "demo_status" {
#   value = module.assignment-8.demo_status
# }
# ------

# ASSIGNMENT 9
# module "assignment-9" {
#   source = "./assignments/assignment-09"
# }

# output "demo_location" {
#   value = module.assignment-9.demo_location
# }
# -----

# ASSIGNMENT 10
# module "assignment-10" {
#   source = "./assignments/assignment-10"
# }

# output "demo_report" {
#   value = module.assignment-10.demo_report
# }
# -----

# ASSIGNMENT 11
# module "assignment-11" {
#   source = "./assignments/assignment-11"
# }

# output "demo_output" {
#   value = module.assignment-11.demo_output
# }

# output "demo_custom_timestamp" {
#   value = module.assignment-11.demo_custom_timestamp
# }
# -----

# ASSIGNMENT 12
module "assignment-12" {
  source = "./assignments/assignment-12"
  file_path = "./demo-assignment-12.json"
}

output "demo_file_nonsensitive" {
  value = module.assignment-12.demo_file_nonsensitive
}

output "demo_file_sensitive" {
  value = module.assignment-12.demo_file_sensitive
  sensitive = true
}
# -----