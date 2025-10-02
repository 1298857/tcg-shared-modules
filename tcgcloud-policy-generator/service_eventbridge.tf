locals {
  eventbridge_allowed = [
    "events:*",
    "schemas:*",
    "scheduler:*",
    "pipes:*",
  ]

  eventbridge_denied = [
    # Denied in SCPs
    # "events:CreatePartnerEventSource",
    # "events:DeletePartnerEventSource",
  ]

  eventbridge_slr = [
    "arn:aws:iam::*:role/aws-service-role/apidestinations.events.amazonaws.com/*",
  ]
}
