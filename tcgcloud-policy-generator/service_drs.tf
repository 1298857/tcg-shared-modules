locals {
  drs_allowed = [
    "drs:*",
  ]
  drs_denied = [
    "drs:InitializeService"
  ]
}
