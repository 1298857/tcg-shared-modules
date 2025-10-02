locals {
  transcribe_allowed = [
    "transcribe:*"
  ]

  transcribe_denied = [
    # Denied through SCPs
    # "transcribe:DeleteMedical*",
    # "transcribe:StartMedical*",
    # "transcribe:CreateMedical*",
    # "transcribe:UpdateMedical*",
  ]
}
