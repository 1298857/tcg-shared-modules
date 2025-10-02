locals {
  route53_allowed = [
    "route53:*",
    "cloudfront:List*",
    "elasticloadbalancing:Describe*",
    "elasticbeanstalk:Describe*",
    "s3:ListBucket",
    "s3:GetBucketLocation",
    "s3:GetBucketWebsite",
    "ec2:Describe*",
    "sns:List*",
    "cloudwatch:Describe*",
    "cloudwatch:Get*",
    "apigateway:GET",
  ]

  route53_denied = [
    # Denied in SCPs
    # "route53:CreateVPCAssociationAuthorization",
    # "route53:DeleteVPCAssociationAuthorization",
    # "route53:AssociateVPCWithHostedZone",
    # "route53:DisassociateVPCFromHostedZone",
  ]

  route53_ro_allowed = [
    "route53:List*",
    "route53:Get*",
    "cloudfront:List*",
    "elasticloadbalancing:Describe*",
    "elasticbeanstalk:Describe*",
    "s3:ListBucket",
    "s3:GetBucketLocation",
    "s3:GetBucketWebsite",
    "ec2:Describe*",
    "sns:List*",
    "cloudwatch:Describe*",
    "cloudwatch:Get*",
    "apigateway:GET",
  ]

  route53_ro_denied = []
}
