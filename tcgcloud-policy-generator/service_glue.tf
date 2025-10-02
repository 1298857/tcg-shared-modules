locals {
  glue_allowed = [
    "databrew:*",
    "glue:*",
    "iam:List*",
    "iam:Get*",
  ]

  glue_denied = [
    # Denied through SCPs
    # "glue:CreateDevEndpoint",
    # "glue:UpdateDevEndpoint",
  ]
}
