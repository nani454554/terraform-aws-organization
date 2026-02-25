provider "aws" {
  region = var.aws_region
}

module "organization" {
  source = "./modules/organization"
}

# Governance OU

module "governance_ou" {
  source    = "./modules/ou"
  name      = "Governance"
  parent_id = module.organization.root_id
}

module "security_account" {
  source    = "./modules/account"
  name      = "Security"
  email     = var.security_account_email
  parent_id = module.governance_ou.ou_id
}

# module "compliance_account" {
#   source    = "./modules/account"
#   name      = "Compliance"
#   email     = var.compliance_account_email
#   parent_id = module.governance_ou.ou_id
# }

# Infrastructure OU

module "infrastructure_ou" {
  source    = "./modules/ou"
  name      = "Infrastructure"
  parent_id = module.organization.root_id
}

module "shared_account" {
  source    = "./modules/account"
  name      = "Shared"
  email     = var.shared_account_email
  parent_id = module.infrastructure_ou.ou_id
}

# module "network_account" {
#   source    = "./modules/account"
#   name      = "Networking"
#   email     = var.network_account_email
#   parent_id = module.infrastructure_ou.ou_id
# }


# Workloads OU

module "workloads_ou" {
  source    = "./modules/ou"
  name      = "Workloads"
  parent_id = module.organization.root_id
}

module "dev_account" {
  source    = "./modules/account"
  name      = "Dev"
  email     = var.dev_account_email
  parent_id = module.workloads_ou.ou_id
}

# module "prod_account" {
#   source    = "./modules/account"
#   name      = "Prod"
#   email     = var.prod_account_email
#   parent_id = module.workloads_ou.ou_id
# }