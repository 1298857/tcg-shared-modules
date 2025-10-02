locals {
  sns_allowed = [
    "sns:*",
  ]

  sns_denied = [
    # Denied in SCPs
    # "sns:CreateSMSSandboxPhoneNumber",
    # "sns:DeleteSMSSandboxPhoneNumber",
    # "sns:OptInPhoneNumber",
    # "sns:SetSMSAttributes",
    # "sns:VerifySMSSandboxPhoneNumber"
  ]
}
