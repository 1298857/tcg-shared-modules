locals {
  stepfunctions_allowed = [
    "states:*",
    "lambda:ListFunctions",
    "iam:ListRoles",
  ]

  stepfunctions_denied = []
}
