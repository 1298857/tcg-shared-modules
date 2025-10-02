
#############
# Module Vars
#############

variable "enable_new_account_setup" {
  type    = bool
  default = true
}

variable "role_permissions_boundary" {
  type    = string
  default = null
}
