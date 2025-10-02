locals {
  bedrock_allowed = [
    "bedrock:*",
  ]

  bedrock_denied = [
    # Denied through SCPs
    # "bedrock:CreateFoundationModelAgreement",
    # "bedrock:CreateProvisionedModelThroughput",
    # "bedrock:DeleteFoundationModelAgreement",
    # "bedrock:UpdateProvisionedModelThroughput",
  ]
}
