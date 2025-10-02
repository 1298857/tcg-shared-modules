locals {
  default_allowed = [
    "notifications:List*",
    "notifications:Get*",
    "oam:List*",
    "oam:Get*",
    "access-analyzer:List*",
    "license-manager:ListReceivedLicenses",
    "compute-optimizer:*",
    "health:Describe*",
    "kms:DescribeKey",
    "securityhub:Describe*",
    "securityhub:Get*",
    "securityhub:List*",
    "tag:*",
  ]
  default_denied = []
}
