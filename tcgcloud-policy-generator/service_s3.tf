locals {
  s3_allowed = [
    "s3:*",
  ]

  s3_denied = [
    # Denied through SCPs
    # "s3:PutBucketObjectLockConfiguration",
    # "s3:PutObjectLegalHold",
    # "s3:PutObjectRetention",
    # "s3:BypassGovernanceRetention",
    # "s3:CreateAccessPointForObjectLambda",
    # "s3:DeleteAccessPointForObjectLambda",
    # "s3:DeleteAccessPointPolicyForObjectLambda",
    # "s3:PutAccessPointConfigurationForObjectLambda",
    # "s3:PutAccessPointPolicyForObjectLambda",
    # "s3:PutAccessPointPublicAccessBlock",
    # "s3:PutAccountPublicAccessBlock",
  ]

  s3_vectors_allowed = [
    # Read-only
    "s3vectors:Get*",
    "s3vectors:List*",
    "s3vectors:QueryVectors",

    # Write
    "s3vectors:CreateIndex",
    "s3vectors:CreateVectorBucket",
    "s3vectors:DeleteIndex",
    "s3vectors:DeleteVectorBucket",
    "s3vectors:DeleteVectorBucketPolicy",
    "s3vectors:DeleteVectors",
    "s3vectors:PutVectorBucketPolicy",
    "s3vectors:PutVectors",
  ]

  s3_vectors_denied = []
}

###############################################
# Allow S3 users read-only access to the specified buckets 
###############################################

data "aws_iam_policy_document" "s3_readonly_buckets" {
  statement {
    actions = [
      "s3:GetObject",
      "s3:GetObjectTagging",
      "s3:GetObjectVersion",
      "s3:GetObjectVersionTagging",
      "s3:GetObjectACL",
    ]
    effect    = "Allow"
    resources = [for b in var.service_list.s3_readonly_buckets : "arn:aws:s3:::${b}/*"]
  }

  statement {
    actions   = ["s3:ListBucket"]
    effect    = "Allow"
    resources = [for b in var.service_list.s3_readonly_buckets : "arn:aws:s3:::${b}"]
  }

  statement {
    actions = [
      "s3:ListAllMyBuckets",
      "s3:GetBucketLocation"
    ]
    effect    = "Allow"
    resources = ["*"]
  }
}
