locals {
  backup_allowed = [
    "backup:List*",
    "backup:Describe*",
    "backup:Get*",
    "backup:Start*",
    "backup:Stop*",
    "backup:Copy*",
    "backup:SearchRecoveryPoint",
  ]

  backup_denied = []
}