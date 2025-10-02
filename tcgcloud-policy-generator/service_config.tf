locals {
  config_user_allowed = [
    "config:Get*",
    "config:Describe*",
    "config:Deliver*",
    "config:List*",
    "config:Select*",
    "tag:GetResources",
    "tag:GetTagKeys",
    "cloudtrail:DescribeTrails",
    "cloudtrail:GetTrailStatus",
    "cloudtrail:LookupEvents"
  ]

  config_user_denied = []
}
