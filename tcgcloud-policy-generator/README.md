# TCG IAM Policy Generator

## Overview

This repository contains a Terraform module designed to manage AWS services with a focus on security and compliance. It provides a structured way to define and enforce policies for various AWS services, including S3, IAM, Lambda, and more. The module is designed to be reusable across different environments or projects, making it easier to manage AWS resources in a consistent manner.

It allows for:

- **Centralized Management**: Centralize the management of AWS services and policies across different projects or environments.
- **Security and Compliance**: Enforce security policies and compliance standards across all managed AWS services.
- **Reusability**: Easily reuse configurations across different projects, reducing duplication and effort.
- **Automated Testing**: Integrate with CI/CD pipelines for automated testing and deployment of AWS resources.

## Repository Structure

The repository is organized into several key directories and files:

- `.devops/`: Contains CI/CD pipeline configurations, specifically for testing the Terraform configurations.
  - `dev-pipeline.yaml`: Defines the CI/CD pipeline for running Terraform tests.
- `main.tf`: The main Terraform configuration file that integrates various service configurations.

- `service_*.tf`: Individual Terraform configurations for specific AWS services (e.g., `service_s3.tf`, `service_iam.tf`).
- `tests/`: Contains Terraform test configurations.
  - `default-policy.tftest.hcl` and `full-policy.tftest.hcl`: Test configurations.
  - `setup/`: Test setup configurations.

## How to Use This Terraform Module

To use this module in other repositories, follow these steps:

1. **Add the Module to Your Terraform Configuration**:

   Include the module in your Terraform configuration and specify the services you want to allow or disallow. For example:

   ```hcl
   module "policy_generator" {
    source = "../../../tcgcloud-policy-generator"
    service_list = {
        lambda        = true
        api_gateway   = true
        support       = true
        textract      = true
        cost_explorer = true
        s3            = true

        iam = true
        iam_passrole = {
            allow     = false
            role_list = ["arn:aws:iam::*:role/*"]
        }
    }
   }
   ```

    A full list of supported services and configuration is below

2. The module will generate an output named 'policy'. This is a Terraform data type of AWS IAM Policy document. You can use this output in your own TF code e.g.
    ```hcl
    data "aws_iam_policy_document" "inline_policy" {
        source_policy_documents = [
            module.policy_generator.policy.json,
        ]
    }
    ```

# Supported Services and Configurations
The below table lists the available configuration options. Services with additional configuration available take a map of those values (see example above).

| Service Name            | Configuration Name      | Additional Configuration                                  | Default Setting | Comments                                                                 |
|-------------------------|-------------------------|-----------------------------------------------------------|-----------------|-------------------------------------------------------------------------|
| ACM                     | acm                     | n/a                                                       | false           |                                                                         |
| Airflow Admin           | airflow_admin           | n/a                                                       | false           |                                                                         |
| API Gateway             | api_gateway             | n/a                                                       | false           |                                                                         |
| Athena                  | athena                  | n/a                                                       | false           |                                                                         |
| Bedrock                 | bedrock                 | n/a                                                       | false           |                                                                         |
| CloudFormation          | cloudformation          | n/a                                                       | false           |                                                                         |
| CloudFront              | cloudfront              | n/a                                                       | false           |                                                                         |
| CloudFront Read-Only    | cloudfront_ro           | n/a                                                       | false           |                                                                         |
| CloudWatch              | cloudwatch              | n/a                                                       | false           |                                                                         |
| CodeBuild               | codebuild               | n/a                                                       | false           |                                                                         |
| CodeCommit Full Access  | codecommit_full_access  | n/a                                                       | false           |                                                                         |
| Cognito                 | cognito                 | n/a                                                       | false           |                                                                         |
| Comprehend              | comprehend              | n/a                                                       | false           |                                                                         |
| Config User             | config_user             | n/a                                                       | false           |                                                                         |
| Cost Explorer           | cost_explorer           | n/a                                                       | false           |                                                                         |
| DataSync                | datasync                | n/a                                                       | false           |                                                                         |
| Default (Others)        | default                 | n/a                                                       | **true**        | Enables proper operation of the AWS Console dashboards.                 |
| Disaster Recovery (DRS) | drs                     | n/a                                                       | false           |                                                                         |
| DMS                     | dms                     | n/a                                                       | false           |                                                                         |
| DynamoDB                | dynamodb                | n/a                                                       | false           |                                                                         |
| EC2 Full Access         | ec2_full_access         | n/a                                                       | false           |                                                                         |
| EC2 Security Groups     | ec2_security_groups     | n/a                                                       | false           |                                                                         |
| EC2 Full Access (Test)  | ec2_full_access_mintest | n/a                                                       | false           |                                                                         |
| EC2 Readonly            | ec2_readonly            | n/a                                                       | false           |                                                                         |
| ECR                     | ecr                     | n/a                                                       | false           |                                                                         |
| ECS                     | ecs                     | n/a                                                       | false           |                                                                         |
| EKS                     | eks                     | n/a                                                       | false           |                                                                         |
| ElastiCache             | elasticache             | n/a                                                       | false           |                                                                         |
| ELB                     | elb                     | n/a                                                       | false           |                                                                         |
| EMR                     | emr                     | n/a                                                       | false           |                                                                         |
| EventBridge             | eventbridge             | n/a                                                       | false           |                                                                         |
| Glacier                 | glacier                 | n/a                                                       | false           |                                                                         |
| Glue                    | glue                    | n/a                                                       | false           |                                                                         |
| IAM                     | iam                     | n/a                                                       | false           |                                                                         |
| IAM Passrole            | iam_passrole            | allow = true/false <br> role_list = [list of role ARNs]   | false           |                                                                         |
| IAM Permission Boundary | iam_permboundary        | enforce = true/false <br> permboundary_arn = permboundary ARN | false       |                                                                         |
| ImageBuilder            | imagebuilder            | n/a                                                       | false           |                                                                         |
| Kafka                   | kafka                   | n/a                                                       | false           |                                                                         |
| Kendra                  | kendra                  | n/a                                                       | false           |                                                                         |
| Kinesis                 | kinesis                 | n/a                                                       | false           |                                                                         |
| KMS Full Access         | kms_full_access         | n/a                                                       | false           |                                                                         |
| Lake Formation          | lakeformation           | n/a                                                       | false           |                                                                         |
| Lambda                  | lambda                  | n/a                                                       | false           |                                                                         |
| Lex                     | lex                     | n/a                                                       | false           |                                                                         |
| Location Services       | locationservices        | n/a                                                       | false           |                                                                         | 
| OpenSearch              | opensearch              | n/a                                                       | false           |                                                                         |
| Organizations Read-Only | organizations_read_only | n/a                                                       | false           |                                                                         |
| RDS                     | rds                     | n/a                                                       | false           |                                                                         |
| Route53                 | route53                 | n/a                                                       | false           |                                                                         |
| Route53 Read-Only       | route53_ro              | n/a                                                       | false           |                                                                         |
| S3                      | s3                      | n/a                                                       | false           |                                                                         |
| S3 Readonly Buckets     | s3_readonly_buckets     | List of bucket names                                      | []              | Allows read-only access to specified buckets.                           |
| SageMaker               | sagemaker               | n/a                                                       | false           |                                                                         |
| Secrets Manager         | secretsmanager          | n/a                                                       | false           |                                                                         |
| Service Quotas          | servicequotas           | n/a                                                       | false           |                                                                         |
| SNS                     | sns                     | n/a                                                       | false           |                                                                         |
| SQS                     | sqs                     | n/a                                                       | false           |                                                                         |
| Step Functions          | stepfunctions           | n/a                                                       | false           |                                                                         |
| Support                 | support                 | n/a                                                       | false           |                                                                         |
| Systems Manager (SSM)   | ssm                     | n/a                                                       | false           |                                                                         |
| Textract                | textract                | n/a                                                       | false           |                                                                         |
| Transcribe              | transcribe              | n/a                                                       | false           |                                                                         |
| Transfer                | transfer                | n/a                                                       | false           |                                                                         |
| Transfer Read-Only      | transfer_ro             | n/a                                                       | false           |                                                                         |
| Translate               | translate               | n/a                                                       | false           |                                                                         |
