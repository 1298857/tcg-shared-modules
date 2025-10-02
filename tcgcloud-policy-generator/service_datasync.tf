locals {
  datasync_allowed = [
    "datasync:*",
    "ec2:CreateNetworkInterface",
    "ec2:CreateNetworkInterfacePermission",
    "ec2:DeleteNetworkInterface",
    "ec2:Describe*",
    "ec2:ModifyNetworkInterfaceAttribute",
    "fsx:Describe*",
    "elasticfilesystem:Describe*",
    "iam:GetRole",
    "iam:ListRoles",
    "logs:CreateLogGroup",
    "logs:DescribeLogGroups",
    "logs:DescribeResourcePolicies",
    "s3:GetBucketLocation",
    "s3:ListAllMyBuckets",
    "s3:ListBucket",
    "s3:ListBucketVersions",
  ]

  datasync_denied = []

  datasync_slr = [
    "arn:aws:iam::*:role/aws-service-role/datasync.amazonaws.com/*",
  ]

}
