run "setup_tests" {
  module {
    source = "./tests/setup"
  }
}

run "default_policy" {
  command = apply

  variables {
    service_list = {}
  }

  # Check that the default policy is generated with content
  assert {
    condition     = strcontains(data.aws_iam_policy_document.policy.json, "health:Describe*")
    error_message = "Default policy contents aren't populated"
  }
}

