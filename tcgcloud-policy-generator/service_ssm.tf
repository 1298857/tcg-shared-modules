locals {
  ssm_allowed = [
    "cloudwatch:PutMetricData",
    "ec2:DescribeInstanceStatus",
    "logs:*",
    "ssm:*",
    "ec2messages:*",
    "ssmmessages:CreateControlChannel",
    "ssmmessages:CreateDataChannel",
    "ssmmessages:OpenControlChannel",
    "ssmmessages:OpenDataChannel"
  ]

  ssm_denied = []

  ssm_slr = ["arn:aws:iam::*:role/aws-service-role/ssm.amazonaws.com/*"]
}
