output "organization_root_id" {
  value = module.organization.root_id
}

output "governance_ou_id" {
  value = module.governance_ou.ou_id
}

output "infrastructure_ou_id" {
  value = module.infrastructure_ou.ou_id
}

output "workloads_ou_id" {
  value = module.workloads_ou.ou_id
}

output "security_account_id" {
  value = module.security_account.account_id
}

# output "compliance_account_id" {
#   value = module.compliance_account.account_id
# }

output "shared_account_id" {
  value = module.shared_account.account_id
}

# output "network_account_id" {
#   value = module.network_account.account_id
# }

output "dev_account_id" {
  value = module.dev_account.account_id
}

# output "prod_account_id" {
#   value = module.prod_account.account_id
# }