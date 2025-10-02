# New Account Setup Lambda

This module deploys a Lambda function that will run after a new account is successfully created through AWS Control Tower. It will assume a pre-existing role in the new account and run a series of steps for the initial configuration. The steps that this Lambda will run are:

1. Remove any default VPCs
2. Set password defaults
3. Turn on S3 public access block
4. Turn on EBS public access block
5. Set IMDSv2 as default
6. Create Backup SLR

## Usage

```hcl
module "new_account_setup_lambda" {
    source = "../new-account-setup-lambda"

    enable_new_account_setup  = true | false
    role_permissions_boundary = <PB for Lambda function> | null
}
```
