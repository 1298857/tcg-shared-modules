locals {
  airflow_admin_allowed = [
    "airflow:*",
    "iam:ListRoles",
    "s3:GetBucketLocation",
    "s3:ListAllMyBuckets",
    "s3:ListBucket",
    "s3:ListBucketVersions",
    "s3:CreateBucket",
    "s3:PutObject",
    "s3:GetEncryptionConfiguration",
    "ec2:Describe*",
    "kms:ListAliases",
  ]

  airflow_admin_denied = []

  airflow_slr = ["arn:aws:iam::*:role/aws-service-role/airflow.amazonaws.com/*"]
}
