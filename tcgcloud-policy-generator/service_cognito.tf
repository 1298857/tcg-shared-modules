locals {
  cognito_allowed = [
    "cognito-identity:*",
    "cognito-idp:*",
    "cognito-sync:*",

    "acm:List*",
    "cloudformation:Describe*",
    "cloudformation:List*",
    "cloudwatch:Describe*",
    "iam:List*",
    "iam:Get*",
    "kinesis:List*",
    "kms:List*",
    "lambda:Get*",
    "lambda:List*",
    "sns:Get*",
    "sns:List*",
  ]

  cognito_denied = []

  cognito_slr_for_service = [
    "cognito-idp.amazonaws.com",
    "email.cognito-idp.amazonaws.com"
  ]
}
