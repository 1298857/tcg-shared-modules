locals {
  elb_allowed = [
    "elasticloadbalancing:*",
    "ec2:Describe*",
    "ec2:Get*",
    "cognito-idp:Describe*",
    "arc-zonal-shift:*",
  ]

  elb_denied = []

  elb_slr_for_service = [
    "elasticloadbalancing.amazonaws.com"
  ]
}
