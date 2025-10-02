locals {
  iam_allowed = [
    "iam:List*",
    "iam:Get*",
    "iam:Tag*",
    "iam:Untag*",
    "iam:Generate*",
    "iam:Simulate*",

    "iam:CreateInstanceProfile",
    "iam:DeleteInstanceProfile",
    "iam:RemoveRoleFromInstanceProfile",
    "iam:AddRoleToInstanceProfile",

    # Role actions
    "iam:AttachRolePolicy",
    "iam:CreateRole",
    "iam:DeleteRole",
    "iam:DeleteRolePolicy",
    "iam:DeleteRolePermissionsBoundary",
    "iam:DetachRolePolicy",
    "iam:PutRolePolicy",
    "iam:PutRolePermissionsBoundary",
    "iam:UpdateAssumeRolePolicy",
    "iam:UpdateRole",
    "iam:UpdateRoleDescription",

    # Policy actions
    "iam:AttachGroupPolicy",
    "iam:CreatePolicy",
    "iam:CreatePolicyVersion",
    "iam:DeleteGroupPolicy",
    "iam:DeletePolicy",
    "iam:DeletePolicyVersion",
    "iam:DetachGroupPolicy",
    "iam:PutGroupPolicy",
    "iam:SetDefaultPolicyVersion",

    # Group actions
    "iam:AttachGroupPolicy",
    "iam:CreateGroup",
    "iam:DeleteGroup",
    "iam:DeleteGroupPolicy",
    "iam:DetachGroupPolicy",
    "iam:PutGroupPolicy",
    "iam:UpdateGroup",

    # User actions
    "iam:AddUserToGroup",
    "iam:AttachUserPolicy",
    "iam:CreateUser",
    "iam:DeleteUser",
    "iam:DeleteUserPermissionsBoundary",
    "iam:DeleteUserPolicy",
    "iam:DetachUserPolicy",
    "iam:PutUserPermissionsBoundary",
    "iam:PutUserPolicy",
    "iam:RemoveUserFromGroup",
    "iam:UpdateUser",
    "iam:CreateAccessKey",
    "iam:DeleteAccessKey",
    "iam:UpdateAccessKey"
  ]

  iam_denied = []

  iam_accesskey_allowed = [
    "iam:CreateAccessKey",
    "iam:DeleteAccessKey",
    "iam:UpdateAccessKey",
    "iam:CreateServiceSpecificCredential"
  ]
  iam_accesskey_denied = []
}

###############################################
# Enforce IAM permission boundary 
###############################################
data "aws_iam_policy_document" "iam_permbounary" {
  statement {
    effect = "Deny"
    actions = [
      "iam:DeletePolicy",
      "iam:DeletePolicyVersion",
      "iam:CreatePolicyVersion",
      "iam:SetDefaultPolicyVersion",
    ]
    resources = [var.service_list.iam_permboundary.permboundary_arn]
  }

  statement {
    effect = "Deny"
    actions = [
      "iam:DeleteUserPermissionsBoundary",
      "iam:DeleteRolePermissionsBoundary"
    ]
    resources = ["*"]
    condition {
      values   = [var.service_list.iam_permboundary.permboundary_arn]
      variable = "iam:PermissionsBoundary"
      test     = "StringEquals"
    }
  }

  statement {
    effect = "Deny"
    actions = [
      "iam:PutUserPermissionsBoundary",
      "iam:PutRolePermissionsBoundary",
      "iam:CreateUser",
      "iam:CreateRole",
    ]
    resources = ["*"]
    condition {
      values   = [var.service_list.iam_permboundary.permboundary_arn]
      variable = "iam:PermissionsBoundary"
      test     = "StringNotEquals"
    }
  }
}

###############################################
# Allow IAM PassRole for specified roles
###############################################
data "aws_iam_policy_document" "iam_passrole" {
  statement {
    effect = "Allow"
    actions = [
      "iam:PassRole",
    ]
    resources = var.service_list.iam_passrole.role_list
  }
}
