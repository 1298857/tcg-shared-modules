locals {
  codebuild_allowed = [
    "codebuild:*",
  ]

  codebuild_denied = [
    # Denied through SCPs
    # "codebuild:DeleteSourceCredentials",
    # "codebuild:ImportSourceCredentials",
    # "codebuild:DeleteOAuthToken",
    # "codebuild:PersistOAuthToken",
    # "codebuild:CreateWebhook",
    # "codebuild:DeleteWebhook",
    # "codebuild:UpdateWebhook",
  ]
}
