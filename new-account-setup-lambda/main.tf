data "aws_caller_identity" "current" {}

module "new_account_setup_lambda" {
  source = "terraform-aws-modules/lambda/aws"

  function_name = "new-account-setup-lambda"
  source_path   = "${path.module}/resources/new-account-setup-lambda/"
  description   = "Run setup functions on a newly provisioned account"
  handler       = "index.lambda_handler"
  runtime       = "python3.12"

  trigger_on_package_timestamp = false
  recreate_missing_package     = true
  ignore_source_code_hash      = true
  attach_policy_statements     = true
  publish                      = true
  timeout                      = 60

  allowed_triggers = {
    trigger_rule = {
      principal  = "events.amazonaws.com"
      source_arn = aws_cloudwatch_event_rule.trigger.arn
    }
  }

  role_permissions_boundary = var.role_permissions_boundary

  policy_statements = {
    sts_perms = {
      effect = "Allow",
      actions = [
        "sts:AssumeRole"
      ]
      resources = [
        "arn:aws:iam::*:role/AWSControlTowerExecution*"
      ]
    }
  }
}

resource "aws_cloudwatch_event_rule" "trigger" {
  name          = "Trigger-New-Account-Setup"
  state         = var.enable_new_account_setup ? "ENABLED" : "DISABLED"
  description   = "Triggers the New Account Setup lambda when a new account is successfully created in Control Tower"
  event_pattern = <<-EOF
    {
      "source": ["aws.controltower"],
      "detail-type": ["AWS Service Event via CloudTrail"],
      "detail": {
        "eventSource": ["controltower.amazonaws.com"],
        "eventName": ["CreateManagedAccount"],
        "serviceEventDetails": {
          "createManagedAccountStatus": {
            "state": ["SUCCEEDED"]
          }
        }
      }
    }
    EOF
}

resource "aws_cloudwatch_event_target" "trigger_lambda_function" {
  rule = aws_cloudwatch_event_rule.trigger.name
  arn  = module.new_account_setup_lambda.lambda_function_arn
}
