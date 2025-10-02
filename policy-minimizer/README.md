Here's a README file for using this Terraform module to minimize an IAM policy.

---

# Terraform IAM Policy Minimizer Module

This Terraform module takes an IAM policy JSON as input and returns a minimized version of the policy. It uses an external Python script to perform the policy minimization after setting up the environment through a shell script.

## Prerequisites

- **Python**: Ensure Python 3 is installed on your build system, as the module requires it for policy minimization.
- **Terraform**: This module is designed for use with Terraform.

## How to Use

### 1. Add the Module to Your Terraform Configuration

Include the module in your Terraform configuration by referencing its path or source repository.

```hcl
module "policy_minimizer" {
  source       = "./path/to/this/module"
  input_policy = var.input_policy
}
```

### 2. Define the Input Policy Variable

The module expects an IAM policy in JSON format as input. Define this policy as a variable in your Terraform configuration:

```hcl
# Example policy JSON as input
data "aws_iam_policy_document" "sample_policy" {
  version = "2012-10-17"

  statement {
    effect = "Allow"
    actions = [
      "s3:*"
    ]
    resources = [
      "*"
    ]
  }
}
```

### 3. Retrieve the Minimized Policy Output

After applying the Terraform configuration, the minimized policy will be available as an output:

```hcl
output "minimized_policy" {
  value = module.policy_minimizer.policy
}
```
