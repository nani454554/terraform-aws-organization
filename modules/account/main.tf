resource "aws_organizations_account" "account" {
  
  name      = var.name
  email     = var.email
  parent_id = var.parent_id

  role_name = "OrganizationAccountAccessRole"
}