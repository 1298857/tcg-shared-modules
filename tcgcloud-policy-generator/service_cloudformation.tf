locals {
  cloudformation_allowed = [
    "cloudformation:*"
  ]

  cloudformation_denied = [
    # Denied through SCPs
    # "cloudformation:ActivateOrganizationsAccess",
    # "cloudformation:DeactivateOrganizationsAccess",
    # "cloudformation:ActivateType",
    # "cloudformation:DeactivateType",
    # "cloudformation:PublishType",
    # "cloudformation:RegisterPublisher",
    # "cloudformation:RegisterType",
  ]
}
