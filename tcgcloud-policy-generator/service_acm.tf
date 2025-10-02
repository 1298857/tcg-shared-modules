locals {
  acm_allowed = [
    "acm:*",
  ]

  acm_denied = [
    # Denied in SCPs
    # "acm:PutAccountConfiguration",
  ]

  acm_slr_for_service = [
    "acm.amazonaws.com"
  ]
}
