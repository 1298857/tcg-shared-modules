locals {
  transfer_allowed = [
    "transfer:*"
  ]
  transfer_denied = []

  transfer_ro_allowed = [
    "transfer:Describe*",
    "transfer:List*",
  ]
  transfer_ro_denied = []
}
