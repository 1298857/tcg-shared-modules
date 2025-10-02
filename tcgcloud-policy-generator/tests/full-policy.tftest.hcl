run "setup_tests" {
  module {
    source = "./tests/setup"
  }
}

run "full_policy" {
  command = apply

  variables {
    service_list = {
      default       = true
      lambda        = true
      api_gateway   = true
      support       = true
      textract      = true
      cost_explorer = true
      iam           = true
      servicequotas = true
      workspaces    = false
      s3            = true

      ec2 = {
        full_access = true
      }

      iam_passrole = {
        allow     = true
        role_list = ["arn:aws:iam::*:role/*"]
      }

      iam_permboundary = {
        enforce          = true
        permboundary_arn = "arn:aws:iam::123456789012:role/test-perm-boundary"
      }
    }
  }

  assert {
    condition     = length(data.aws_iam_policy_document.policy.minified_json) < 10240
    error_message = "Maximum policy size exceeds 10,240 characters"
  }
}

