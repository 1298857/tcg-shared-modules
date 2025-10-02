locals {
  dynamodb_allowed = [
    "dynamodb:*",
    "application-autoscaling:DeleteScalingPolicy",
    "application-autoscaling:DeregisterScalableTarget",
    "application-autoscaling:Describe*",
    "application-autoscaling:PutScalingPolicy",
    "application-autoscaling:RegisterScalableTarget",
    "cloudwatch:DeleteAlarms",
    "cloudwatch:Describe*",
    "cloudwatch:Get*",
    "cloudwatch:List*",
    "cloudwatch:PutMetricAlarm",
    "datapipeline:ActivatePipeline",
    "datapipeline:CreatePipeline",
    "datapipeline:DeletePipeline",
    "datapipeline:Describe*",
    "datapipeline:Get*",
    "datapipeline:List*",
    "datapipeline:PutPipelineDefinition",
    "datapipeline:QueryObjects",
    "ec2:Describe*",
    "iam:Get*",
    "iam:List*",
    "kms:Describe*",
    "kms:List*",
    "sns:CreateTopic",
    "sns:DeleteTopic",
    "sns:List*",
    "sns:Subscribe",
    "sns:Unsubscribe",
    "sns:SetTopicAttributes",
    "lambda:CreateFunction",
    "lambda:List*",
    "lambda:CreateEventSourceMapping",
    "lambda:DeleteEventSourceMapping",
    "lambda:GetFunctionConfiguration",
    "lambda:DeleteFunction",
    "resource-groups:List*",
    "resource-groups:Get*",
    "resource-groups:DeleteGroup",
    "resource-groups:CreateGroup",
    "tag:Get*",
    "kinesis:List*",
    "kinesis:Describe*"
  ]

  dynamodb_denied = [
    # Restricted via SCP
    # "dynamodb:PurchaseReservedCapacityOfferings",
  ]

  dynamodb_slr_for_service = [
    "replication.dynamodb.amazonaws.com",
    "dax.amazonaws.com",
    "dynamodb.application-autoscaling.amazonaws.com",
    "contributorinsights.dynamodb.amazonaws.com",
    "kinesisreplication.dynamodb.amazonaws.com"
  ]
}
