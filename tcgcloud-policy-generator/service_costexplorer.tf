locals {
  costexplorer_allowed = [
    "ce:*",
    "account:GetAccountInformation",
    "billing:Get*",
    "billing:List*",
    "freetier:Get*",
  ]

  costexplorer_denied = [
    # Denied through SCPs
    # "ce:UpdatePreferences",
    # "ce:UpdateConsoleActionSetEnforced"
  ]
}
