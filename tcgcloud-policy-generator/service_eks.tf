locals {
  eks_allowed = [
    "eks:*",
    "sts:GetCallerIdentity",
  ]

  eks_denied = [
    # Denied through SCPs
    # "eks:CreateEksAnywhereSubscription",
    # "eks:DeleteEksAnywhereSubscription",
    # "eks:UpdateEksAnywhereSubscription",
  ]
}
