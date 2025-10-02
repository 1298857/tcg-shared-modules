locals {
  opensearch_allowed = [
    "aoss:*",
    "es:*",
    "opensearch:*",
    "osis:*",
  ]

  opensearch_denied = []

  opensearch_slr = [
    "arn:aws:iam::*:role/aws-service-role/observability.aoss.amazonaws.com/*",
  ]
}
