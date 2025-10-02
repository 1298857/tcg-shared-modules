locals {
  lambda_allowed = [
    "lambda:*",
    "cloudformation:Describe*",
    "cloudformation:List*",
    "ec2:Describe*",
    "ec2:CreateNetworkInterface",
    "ec2:DeleteNetworkInterface",
    "ec2:AssignPrivateIpAddresses",
    "ec2:UnassignPrivateIpAddresses",
    "kms:ListAliases",
    "states:DescribeStateMachine",
    "states:ListStateMachines",
    "xray:GetTraceSummaries",
    "xray:BatchGetTraces",
  ]

  lambda_denied = [
    # Denied in SCPs
    # "lambda:CreateFunctionUrlConfig",
    # "lambda:DeleteFunctionUrlConfig",
    # "lambda:InvokeFunctionUrl",
    # "lambda:UpdateFunctionUrlConfig",
  ]
}
