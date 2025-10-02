locals {
  cloudwatch_allowed = [
    "applicationinsights:*",
    "application-signals:*",
    "cloudwatch:*",
    "logs:*",
    "oam:*",
    "synthetics:*",
    "cloudtrail:Describe*",
    "cloudtrail:Get*",
    "cloudtrail:List*",
    "cloudtrail:LookupEvents",
    "cloudtrail:GenerateQuery",
    "cloudtrail:CancelQuery",
  ]

  cloudwatch_denied = []
}
