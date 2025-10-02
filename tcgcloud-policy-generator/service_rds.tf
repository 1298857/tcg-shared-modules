locals {
  rds_allowed = [
    "rds:*",
    "rds-data:*",
    "rds-db:connect",
  ]

  rds_denied = []

  rds_slr = ["arn:aws:iam::*:role/aws-service-role/rds.amazonaws.com/*"]
}
