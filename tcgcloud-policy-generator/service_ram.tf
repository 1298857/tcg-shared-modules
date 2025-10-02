locals {
  ram_limited_sharing_allowed = [
    "ram:Get*",
    "ram:List*",
    "ram:Tag*",
    "ram:Untag*",
    "ram:AssociateResourceSharePermission",
    "ram:CreatePermission",
    "ram:CreatePermissionVersion",
    "ram:DeletePermission",
    "ram:DeletePermissionVersion",
    "ram:DisassociateResourceSharePermission",
    "ram:RejectResourceShareInvitation",
    "ram:ReplacePermissionAssociations",
    "ram:SetDefaultPermissionVersion",
    "ram:DeleteResourceShare",
    "ram:DisassociateResourceShare",
    "ram:UpdateResourceShare"    
  ]

  ram_limited_sharing_denied = []
}
###############################################
# Allow Ram access to share resources with specific accounts 
###############################################

data "aws_iam_policy_document" "ram_limited_sharing" {
  statement {
    actions = [
      "ram:CreateResourceShare",
      "ram:AssociateResourceShare"
    ]
    effect    = "Allow"
    resources = ["*"]
    condition {
      test     = "StringEqualsIfExists"
      variable = "ram:Principal"
      values   = var.service_list.ram_limited_sharing
    }
  }

}
