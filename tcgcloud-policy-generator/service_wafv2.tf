locals {
  wafv2_allowed = [
    "wafv2:*",
    "waf:*",
    "waf-regional:*",
    "s3:ListAllMyBuckets",
    "ec2:DescribeRegions",
    "cloudwatch:Get*",
    "cloudwatch:List*",
  ]

  wafv2_denied = []

  wafv2_ro_allowed = [
    "wafv2:List*",
    "wafv2:Describe*",
    "wafv2:Get*",
    "waf:Get*",
    "waf:List*",
    "waf-regional:Get*",
    "waf-regional:List*",
  ]
  
  wafv2_ro_denied = []
}
