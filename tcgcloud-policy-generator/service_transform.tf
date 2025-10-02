locals {
  transform_allowed = [
    "transform:AssociateConnectorResource",
    "transform:CreateProfile",
    "transform:DeleteProfile",
    "transform:GetConnector",
    "transform:ListProfiles",
    "transform:RejectConnector",
    "transform:UpdateProfile",
    "transform:DeleteConnector",
    "transform:ListConnectors",
    "transform:ListTagsForResource",
    "transform:TagResource",
    "transform:UntagResource",

    "s3:GetBucketPublicAccessBlock",
    "s3:GetAccountPublicAccessBlock",
    "organizations:ListAWSServiceAccessForOrganization",
    "organizations:DescribeOrganization",
  ]

  transform_denied = []

}
