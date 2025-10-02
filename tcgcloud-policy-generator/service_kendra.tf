locals {
  kendra_allowed = [
    "kendra-ranking:*",
    "kendra:*",
    "sso-directory:List*",
    "sso-directory:Search*",
    "sso-directory:Describe*",
    "sso:List*",
    "sso:Get*",
    "sso:DescribeRegisteredRegions",
    "sso:CreateManagedApplicationInstance",
    "sso:DeleteManagedApplicationInstance",
    "sso:UpdateManagedApplicationInstanceStatus",
    "sso:AssociateProfile",
    "sso:DisassociateProfile",
    "organizations:DescribeOrganization",
    "organizations:DescribeAccount"
  ]

  kendra_denied = []
}
