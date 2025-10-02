locals {
  ecr_allowed = [
    "ecr:*",
  ]

  ecr_denied = [
    # Denied through SCPs
    # "ecr:PutAccountSetting",
  ]
}
