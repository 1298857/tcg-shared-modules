locals {
 
  # SES ReadOnly Access
 
  ses_ro_allowed = [
    "ses:Get*",
    "ses:List*",
    "ses:Describe*"
  ]

  ses_ro_denied = []

  # SES SendEmail Access (limited)
 
  ses_send_allowed = [
    "ses:SendEmail",
    "ses:SendRawEmail"
  ]

  ses_send_denied = []

  # SES Full Access

  ses_full_access_allowed = [
    "ses:*"
  ]

  # Explicitly deny risky actions
  ses_full_access_denied = [
     "ses:CreateEmailIdentity",
     "ses:DeleteEmailIdentity",
	   "ses:DeleteEmailIdentityPolicy",
	   "ses:UpdateEmailIdentityPolicy"
  ]
}