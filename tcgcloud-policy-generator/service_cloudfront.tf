locals {
  cloudfront_allowed = [
    "cloudfront:*",
    "cloudfront-keyvaluestore:*",
    "acm:List*",
    "iam:List*",
    "waf:List*",
    "waf:Get*",
    "wafv2:List*",
    "wafv2:Get*",
    "kinesis:List*",
    "kinesis:Describe*",
    "ec2:Describe*",
    "elasticloadbalancing:Describe*",
    "s3:ListAllMyBuckets",
  ]

  cloudfront_denied = [
    # Denied in SCPs
    # "cloudfront:CreateSavingsPlan",
  ]

  cloudfront_ro_allowed = [
    "cloudfront:Describe*",
    "cloudfront:Get*",
    "cloudfront:List*",
    "cloudfront-keyvaluestore:Describe*",
    "cloudfront-keyvaluestore:List*",
    "cloudfront-keyvaluestore:Get*",
    "acm:List*",
    "iam:List*",
    "waf:List*",
    "waf:Get*",
    "wafv2:List*",
    "wafv2:Get*",
    "kinesis:List*",
    "kinesis:Describe*",
    "ec2:Describe*",
    "elasticloadbalancing:Describe*",
    "s3:ListAllMyBuckets",
  ]

  cloudfront_ro_denied = []
}
