locals {
  translate_allowed = [
    "translate:*",
    "comprehend:DetectDominantLanguage",
    "cloudwatch:GetMetricStatistics",
    "cloudwatch:ListMetrics",
    "s3:ListAllMyBuckets",
    "s3:ListBucket",
    "s3:GetBucketLocation",
    "iam:ListRoles",
    "iam:GetRole"
  ]

  translate_denied = []
}
