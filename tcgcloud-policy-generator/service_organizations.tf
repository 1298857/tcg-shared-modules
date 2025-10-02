locals {
  organizations_read_only_allowed = [
    "organizations:Describe*",
    "organizations:List*"
  ]

  organizations_read_only_denied = []
}

