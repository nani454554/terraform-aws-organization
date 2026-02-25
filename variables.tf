variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}

variable "security_account_email" {
  type = string
  default = "nikhilkumar454554+security@gmail.com"
}

# variable "compliance_account_email" {
#   type = string
#   default = "bandinikhilkumar4545+compliance@gmail.com"
# }

variable "shared_account_email" {
  type = string
  default = "nikhilkumar454554+shared@gmail.com"
}

# variable "network_account_email" {
#   type = string
#   default = "bandinikhilkumar4545+network@gmail.com"
# }

variable "dev_account_email" {
  type = string
  default = "nikhilkumar454554+dev@gmail.com"
}

# variable "prod_account_email" {
#   type = string
#   default = "bandinikhilkumar4545+prod@gmail.com"
# }