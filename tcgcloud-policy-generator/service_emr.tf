locals {
  emr_allowed = [
    "emr-serverless:*",
    "emr-containers:*",
    "elasticmapreduce:*"
  ]
  emr_denied = [
    # Denied in SCPs
    # "elasticmapreduce:PutBlockPublicAccessConfiguration"
  ]
}
