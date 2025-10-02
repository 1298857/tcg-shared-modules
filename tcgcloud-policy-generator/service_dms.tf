locals {
  dms_allowed = [
    "dms:*",
    "kms:ListAliases",
    "kms:DescribeKey",
    "iam:GetRole",
    "ec2:DescribeVpcs",
    "ec2:DescribeInternetGateways",
    "ec2:DescribeAvailabilityZones",
    "ec2:DescribeSubnets",
    "ec2:DescribeSecurityGroups",
    "ec2:ModifyNetworkInterfaceAttribute",
    "ec2:CreateNetworkInterface",
    "ec2:DeleteNetworkInterface",
    "cloudwatch:Get*",
    "cloudwatch:List*",
    "logs:DescribeLogGroups",
    "logs:DescribeLogStreams",
    "logs:FilterLogEvents",
    "logs:GetLogEvents",
  ]

  dms_denied = []

  dms_slr = [
    "arn:aws:iam::*:role/aws-service-role/dms.amazonaws.com/*",
  ]
}
