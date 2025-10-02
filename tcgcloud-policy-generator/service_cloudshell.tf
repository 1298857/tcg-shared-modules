locals {
  cloudshell_allowed = [
    "cloudshell:CreateEnvironment",
    "cloudshell:CreateSession",
    "cloudshell:DeleteEnvironment",
    "cloudshell:GetEnvironmentStatus",
    "cloudshell:GetFileDownloadUrls",
    "cloudshell:PutCredentials",
    "cloudshell:StartEnvironment",
    "cloudshell:StopEnvironment",
    "cloudshell:Describe*",
  ]

  cloudshell_denied = []
}
