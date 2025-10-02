locals {
  imagebuilder_allowed = [
    "imagebuilder:*",
    "sns:List*",
    "sns:Publish",
    "license-manager:List*",
    "iam:Get*",
    "iam:List*",
    "s3:ListAllMyBuckets",
    "s3:GetBucketLocation",
    "ec2:Describe*",
  ]

  imagebuilder_denied = []

  imagebuilder_slr = [
    "arn:aws:iam::*:role/aws-service-role/imagebuilder.amazonaws.com/*",
  ]
}
