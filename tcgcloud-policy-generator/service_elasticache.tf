locals {
  elasticache_allowed = [
    "elasticache:*",
    "ec2:Describe*",
    "kms:List*",
    "kms:Describe*",
    "application-autoscaling:Describe*",

    "ec2:AuthorizeSecurityGroupIngress",
    "ec2:CreateNetworkInterface",
    "ec2:CreateSecurityGroup",
    "ec2:DeleteNetworkInterface",
    "ec2:DeleteSecurityGroup",
    "ec2:ModifyNetworkInterfaceAttribute",
    "ec2:CreateTags",
    "ec2:RevokeSecurityGroupIngress",
    "cloudwatch:PutMetricData",
  ]

  elasticache_denied = [
    # Denied through SCPs
    # "elasticache:PurchaseReservedCacheNodesOffering"
  ]

  elasticache_slr_for_service = [
    "elasticache.amazonaws.com"
  ]
}

###############################################
# Allow ElastiCache users to manage VPC Endpoints
###############################################
data "aws_iam_policy_document" "elasticache_vpc_endpoints" {
  statement {
    effect = "Allow"
    actions = [
      "ec2:CreateVpcEndpoint",
      "ec2:DeleteVpcEndpoints"
    ]
    resources = ["*"]
    condition {
      test     = "StringLike"
      variable = "ec2:VpceServiceName"
      values   = ["com.amazonaws.elasticache.serverless.*"]
    }
  }

  statement {
    sid    = "ModifyVpcEndpoints"
    effect = "Allow"
    actions = [
      "ec2:ModifyVpcEndpoint"
    ]
    resources = ["*"]
    condition {
      test     = "StringEquals"
      variable = "ec2:ResourceTag/AmazonElastiCacheManaged"
      values   = ["true"]
    }
  }

  statement {
    sid    = "AllowAccessToElastiCacheTaggedVpcEndpoints"
    effect = "Allow"
    actions = [
      "ec2:CreateVpcEndpoint",
      "ec2:ModifyVpcEndpoint"
    ]
    not_resources = ["arn:aws:ec2:*:*:vpc-endpoint/*"]
  }
}