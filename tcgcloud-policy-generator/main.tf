variable "minimize_policy" {
  type    = bool
  default = false
}

variable "service_list" {
  type = object({
    # Service options
    default       = optional(bool, true)
    administrator = optional(bool, false)

    acm                     = optional(bool, false)
    airflow_admin           = optional(bool, false)
    api_gateway             = optional(bool, false)
    athena                  = optional(bool, false)
    backup                  = optional(bool, false)
    bedrock                 = optional(bool, false)
    cloudformation          = optional(bool, false)
    cloudfront              = optional(bool, false)
    cloudfront_ro           = optional(bool, false)
    cloudshell              = optional(bool, false)
    cloudwatch              = optional(bool, false)
    codebuild               = optional(bool, false)
    codecommit_full_access  = optional(bool, false)
    cognito                 = optional(bool, false)
    comprehend              = optional(bool, false)
    config_user             = optional(bool, false)
    cost_explorer           = optional(bool, false)
    datasync                = optional(bool, false)
    dms                     = optional(bool, false)
    drs                     = optional(bool, false)
    dynamodb                = optional(bool, false)
    ec2_full_access         = optional(bool, false)
    ec2_readonly            = optional(bool, false)
    ec2_security_groups     = optional(bool, false)
    ecr                     = optional(bool, false)
    ecs                     = optional(bool, false)
    efs_ro                  = optional(bool, false)
    eks                     = optional(bool, false)
    elasticache             = optional(bool, false)
    elb                     = optional(bool, false)
    emr                     = optional(bool, false)
    eventbridge             = optional(bool, false)
    glacier                 = optional(bool, false)
    glue                    = optional(bool, false)
    iam                     = optional(bool, false)
    imagebuilder            = optional(bool, false)
    kafka                   = optional(bool, false)
    kendra                  = optional(bool, false)
    kinesis                 = optional(bool, false)
    kms_full_access         = optional(bool, false)
    lakeformation           = optional(bool, false)
    lambda                  = optional(bool, false)
    lex                     = optional(bool, false)
    locationservices        = optional(bool, false)
    opensearch              = optional(bool, false)
    organizations_read_only = optional(bool, false)
    ram_limited_sharing     = optional(list(string), [])
    rds                     = optional(bool, false)
    route53                 = optional(bool, false)
    route53_ro              = optional(bool, false)
    s3                      = optional(bool, false)
    s3_readonly_buckets     = optional(list(string), [])
    s3_vectors              = optional(bool, false)
    ses_ro                  = optional(bool, false)
    ses_full_access         = optional(bool, false)
    ses_send                = optional(bool, false)
    sagemaker               = optional(bool, false)
    secretsmanager          = optional(bool, false)
    servicequotas           = optional(bool, false)
    sns                     = optional(bool, false)
    sqs                     = optional(bool, false)
    ssm                     = optional(bool, false)
    stepfunctions           = optional(bool, false)
    support                 = optional(bool, false)
    textract                = optional(bool, false)
    transcribe              = optional(bool, false)
    transfer                = optional(bool, false)
    transfer_ro             = optional(bool, false)
    transform               = optional(bool, false)
    translate               = optional(bool, false)
    wafv2                   = optional(bool, false)
    wafv2_ro                = optional(bool, false)              

    # Test policy for minimized EC2 policy
    ec2_full_access_mintest = optional(bool, false)

    # Other options
    iam_accesskeys = optional(bool, false)
    iam_passrole = optional(object({
      allow     = optional(bool, false)
      role_list = optional(list(string), [])
    }), {})

    iam_permboundary = optional(object({
      enforce          = optional(bool, false)
      permboundary_arn = optional(string, "")
    }), {})
  })
}

locals {
  passrole_service_list = distinct(concat(
    var.service_list.airflow_admin ? ["airflow.amazonaws.com"] : [],
    var.service_list.backup ? ["backup.amazonaws.com"] : [],
    var.service_list.bedrock ? ["bedrock.amazonaws.com"] : [],
    var.service_list.cloudformation ? ["cloudformation.amazonaws.com"] : [],
    var.service_list.comprehend ? ["comprehend.amazonaws.com"] : [],
    var.service_list.datasync ? ["datasync.amazonaws.com"] : [],
    var.service_list.dms ? ["dms.amazonaws.com"] : [],
    var.service_list.dynamodb ? ["application-autoscaling.amazonaws.com", "dax.amazonaws.com"] : [],
    var.service_list.ec2_full_access ? ["ec2.amazonaws.com"] : [],
    var.service_list.ec2_full_access_mintest ? ["ec2.amazonaws.com"] : [],
    var.service_list.ecs ? ["ecs.amazonaws.com", "ecs-tasks.amazonaws.com"] : [],
    var.service_list.eks ? ["eks.amazonaws.com"] : [],
    var.service_list.eventbridge ? ["scheduler.amazonaws.com", "events.amazonaws.com", "pipes.amazonaws.com"] : [],
    var.service_list.glue ? ["glue.amazonaws.com"] : [],
    var.service_list.kafka ? ["kafkaconnect.amazonaws.com"] : [],
    var.service_list.lakeformation ? ["lakeformation.amazonaws.com"] : [],
    var.service_list.lambda ? ["lambda.amazonaws.com"] : [],
    var.service_list.lex ? ["lex.amazonaws.com", "lexv2.amazonaws.com", "channels.lexv2.amazonaws.com"] : [],
    var.service_list.sagemaker ? ["sagemaker.amazonaws.com"] : [],
    var.service_list.stepfunctions ? ["states.amazonaws.com"] : [],
    var.service_list.transfer ? ["transfer.amazonaws.com"] : [],
    var.service_list.transform ? ["transform.amazonaws.com"] : [],
  ))

  passrole_role_list = distinct(concat(
    var.service_list.iam_passrole.allow ? var.service_list.iam_passrole.role_list : [],
  ))

  slr_list = distinct(concat(
    var.service_list.airflow_admin ? local.airflow_slr : [],
    var.service_list.datasync ? local.datasync_slr : [],
    var.service_list.dms ? local.dms_slr : [],
    var.service_list.eventbridge ? local.eventbridge_slr : [],
    var.service_list.imagebuilder ? local.imagebuilder_slr : [],
    var.service_list.kafka ? local.kafka_slr : [],
    var.service_list.lakeformation ? local.lakeformation_slr : [],
    var.service_list.lex ? local.lex_slr : [],
    var.service_list.opensearch ? local.opensearch_slr : [],
    var.service_list.rds ? local.rds_slr : [],
    var.service_list.ssm ? local.ssm_slr : [],
  ))

  slr_for_service_list = distinct(concat(
    var.service_list.acm ? local.acm_slr_for_service : [],
    var.service_list.cognito ? local.cognito_slr_for_service : [],
    var.service_list.dynamodb ? local.dynamodb_slr_for_service : [],
    var.service_list.elb ? local.elb_slr_for_service : [],
    var.service_list.elasticache ? local.elasticache_slr_for_service : [],
  ))

  allow_list = distinct(concat(
    # Allow creation of all SLR roles if needed - these are controlled by AWS so low risk here.
    length(local.slr_list) + length(local.slr_for_service_list) > 0 ? ["iam:CreateServiceLinkedRole"] : [],

    var.service_list.default ? local.default_allowed : [],
    var.service_list.administrator ? local.administrator_allowed : [],

    var.service_list.acm ? local.acm_allowed : [],
    var.service_list.airflow_admin ? local.airflow_admin_allowed : [],
    var.service_list.api_gateway ? local.api_gateway_allowed : [],
    var.service_list.athena ? local.athena_allowed : [],
    var.service_list.backup ? local.backup_allowed : [],
    var.service_list.bedrock ? local.bedrock_allowed : [],
    var.service_list.cloudformation ? local.cloudformation_allowed : [],
    var.service_list.cloudfront ? local.cloudfront_allowed : [],
    var.service_list.cloudfront_ro ? local.cloudfront_ro_allowed : [],
    var.service_list.cloudshell ? local.cloudshell_allowed : [],
    var.service_list.cloudwatch ? local.cloudwatch_allowed : [],
    var.service_list.codebuild ? local.codebuild_allowed : [],
    var.service_list.codecommit_full_access ? local.codecommit_full_allowed : [],
    var.service_list.cognito ? local.cognito_allowed : [],
    var.service_list.comprehend ? local.comprehend_allowed : [],
    var.service_list.config_user ? local.config_user_allowed : [],
    var.service_list.cost_explorer ? local.costexplorer_allowed : [],
    var.service_list.datasync ? local.datasync_allowed : [],
    var.service_list.dms ? local.dms_allowed : [],
    var.service_list.drs ? local.drs_allowed : [],
    var.service_list.dynamodb ? local.dynamodb_allowed : [],
    var.service_list.ec2_full_access ? local.ec2_full_access_allowed : [],
    var.service_list.ec2_full_access_mintest ? local.ec2_full_access_mintest_allowed : [],
    var.service_list.ec2_readonly ? local.ec2_readonly_allowed : [],
    var.service_list.ec2_security_groups ? local.ec2_security_group_allowed : [],
    var.service_list.ecr ? local.ecr_allowed : [],
    var.service_list.ecs ? local.ecs_allowed : [],
    var.service_list.efs_ro ? local.efs_ro_allowed : [],
    var.service_list.eks ? local.eks_allowed : [],
    var.service_list.elasticache ? local.elasticache_allowed : [],
    var.service_list.elb ? local.elb_allowed : [],
    var.service_list.emr ? local.emr_allowed : [],
    var.service_list.eventbridge ? local.eventbridge_allowed : [],
    var.service_list.glacier ? local.glacier_allowed : [],
    var.service_list.glue ? local.glue_allowed : [],
    var.service_list.iam ? local.iam_allowed : [],
    var.service_list.iam_accesskeys ? local.iam_accesskey_allowed : [],
    var.service_list.imagebuilder ? local.imagebuilder_allowed : [],
    var.service_list.kafka ? local.kafka_allowed : [],
    var.service_list.kendra ? local.kendra_allowed : [],
    var.service_list.kinesis ? local.kinesis_allowed : [],
    var.service_list.kms_full_access ? local.kms_full_access_allowed : [],
    var.service_list.lakeformation ? local.lakeformation_allowed : [],
    var.service_list.lambda ? local.lambda_allowed : [],
    var.service_list.lex ? local.lex_allowed : [],
    var.service_list.locationservices ? local.locationservices_allowed : [],
    var.service_list.opensearch ? local.opensearch_allowed : [],
    var.service_list.organizations_read_only ? local.organizations_read_only_allowed : [],
    var.service_list.rds ? local.rds_allowed : [],
    var.service_list.route53 ? local.route53_allowed : [],
    var.service_list.route53_ro ? local.route53_ro_allowed : [],
    var.service_list.s3 ? local.s3_allowed : [],
    var.service_list.s3_vectors ? local.s3_vectors_allowed : [],
    var.service_list.sagemaker ? local.sagemaker_allowed : [],
    var.service_list.secretsmanager ? local.secretsmanager_allowed : [],
    var.service_list.servicequotas ? local.servicequotas_allowed : [],
    var.service_list.sns ? local.sns_allowed : [],
    var.service_list.sqs ? local.sqs_allowed : [],
    var.service_list.ssm ? local.ssm_allowed : [],
    var.service_list.stepfunctions ? local.stepfunctions_allowed : [],
    var.service_list.support ? local.support_allowed : [],
    var.service_list.ses_ro ? local.ses_ro_allowed : [],
    var.service_list.ses_send ? local.ses_send_allowed : [],
    var.service_list.ses_full_access ? local.ses_full_access_allowed : [],
    var.service_list.textract ? local.textract_allowed : [],
    var.service_list.transcribe ? local.transcribe_allowed : [],
    var.service_list.transfer ? local.transfer_allowed : [],
    var.service_list.transfer_ro ? local.transfer_ro_allowed : [],
    var.service_list.transform ? local.transform_allowed : [],
    var.service_list.translate ? local.translate_allowed : [],
    var.service_list.wafv2 ? local.wafv2_allowed : [],
    var.service_list.wafv2_ro ? local.wafv2_ro_allowed : [],

    length(var.service_list.ram_limited_sharing) > 0 ? local.ram_limited_sharing_allowed : [],
  ))

  deny_list = distinct(concat(
    var.service_list.default ? local.default_denied : [],
    var.service_list.administrator ? local.administrator_denied : [],

    var.service_list.acm ? local.acm_denied : [],
    var.service_list.airflow_admin ? local.airflow_admin_denied : [],
    var.service_list.api_gateway ? local.api_gateway_denied : [],
    var.service_list.athena ? local.athena_denied : [],
    var.service_list.backup ? local.backup_denied : [],
    var.service_list.bedrock ? local.bedrock_denied : [],
    var.service_list.cloudformation ? local.cloudformation_denied : [],
    var.service_list.cloudfront ? local.cloudfront_denied : [],
    var.service_list.cloudfront_ro ? local.cloudfront_ro_denied : [],
    var.service_list.cloudshell ? local.cloudshell_denied : [],
    var.service_list.cloudwatch ? local.cloudwatch_denied : [],
    var.service_list.codebuild ? local.codebuild_denied : [],
    var.service_list.codecommit_full_access ? local.codecommit_full_denied : [],
    var.service_list.cognito ? local.cognito_denied : [],
    var.service_list.comprehend ? local.comprehend_denied : [],
    var.service_list.config_user ? local.config_user_denied : [],
    var.service_list.cost_explorer ? local.costexplorer_denied : [],
    var.service_list.datasync ? local.datasync_denied : [],
    var.service_list.dms ? local.dms_denied : [],
    var.service_list.drs ? local.drs_denied : [],
    var.service_list.dynamodb ? local.dynamodb_denied : [],
    var.service_list.ec2_full_access ? local.ec2_full_access_denied : [],
    var.service_list.ec2_full_access_mintest ? local.ec2_full_access_mintest_denied : [],
    var.service_list.ec2_readonly ? local.ec2_readonly_denied : [],
    var.service_list.ec2_security_groups ? local.ec2_security_group_denied : [],
    var.service_list.ecr ? local.ecr_denied : [],
    var.service_list.ecs ? local.ecs_denied : [],
    var.service_list.efs_ro ? local.efs_ro_denied : [],
    var.service_list.eks ? local.eks_denied : [],
    var.service_list.elasticache ? local.elasticache_denied : [],
    var.service_list.elb ? local.elb_denied : [],
    var.service_list.emr ? local.emr_denied : [],
    var.service_list.eventbridge ? local.eventbridge_denied : [],
    var.service_list.glacier ? local.glacier_denied : [],
    var.service_list.glue ? local.glue_denied : [],
    var.service_list.iam ? local.iam_denied : [],
    var.service_list.iam_accesskeys ? local.iam_accesskey_denied : [],
    var.service_list.imagebuilder ? local.imagebuilder_denied : [],
    var.service_list.kafka ? local.kafka_denied : [],
    var.service_list.kendra ? local.kendra_denied : [],
    var.service_list.kinesis ? local.kinesis_denied : [],
    var.service_list.kms_full_access ? local.kms_full_access_denied : [],
    var.service_list.lakeformation ? local.lakeformation_denied : [],
    var.service_list.lambda ? local.lambda_denied : [],
    var.service_list.lex ? local.lex_denied : [],
    var.service_list.locationservices ? local.locationservices_denied : [],
    var.service_list.opensearch ? local.opensearch_denied : [],
    var.service_list.organizations_read_only ? local.organizations_read_only_denied : [],
    var.service_list.rds ? local.rds_denied : [],
    var.service_list.route53 ? local.route53_denied : [],
    var.service_list.route53_ro ? local.route53_ro_denied : [],
    var.service_list.s3 ? local.s3_denied : [],
    var.service_list.s3_vectors ? local.s3_vectors_denied : [],
    var.service_list.sagemaker ? local.sagemaker_denied : [],
    var.service_list.secretsmanager ? local.secretsmanager_denied : [],
    var.service_list.servicequotas ? local.servicequotas_denied : [],
    var.service_list.sns ? local.sns_denied : [],
    var.service_list.sqs ? local.sqs_denied : [],
    var.service_list.ssm ? local.ssm_denied : [],
    var.service_list.stepfunctions ? local.stepfunctions_denied : [],
    var.service_list.support ? local.support_denied : [],
    var.service_list.ses_ro ? local.ses_ro_denied : [],
    var.service_list.ses_send ? local.ses_send_denied : [],
    var.service_list.ses_full_access ? local.ses_full_access_denied : [],
    var.service_list.textract ? local.textract_denied : [],
    var.service_list.transcribe ? local.transcribe_denied : [],
    var.service_list.transfer ? local.transfer_denied : [],
    var.service_list.transfer_ro ? local.transfer_ro_denied : [],
    var.service_list.transform ? local.transform_denied : [],
    var.service_list.translate ? local.translate_denied : [],
    var.service_list.wafv2 ? local.wafv2_denied : [],
    var.service_list.wafv2_ro ? local.wafv2_ro_denied : [],

    length(var.service_list.ram_limited_sharing) > 0 ? local.ram_limited_sharing_denied : [],
  ))
}

data "aws_iam_policy_document" "policy" {
  # Allowed statements for * resources
  dynamic "statement" {
    for_each = length(local.allow_list) > 0 ? [1] : []
    content {
      actions   = local.allow_list
      resources = ["*"]
      effect    = "Allow"
    }
  }

  # Denied statements for * resources
  dynamic "statement" {
    for_each = length(local.deny_list) > 0 ? [1] : []
    content {
      actions   = local.deny_list
      resources = ["*"]
      effect    = "Deny"
    }
  }

  # Allow PassRole * for specific services
  dynamic "statement" {
    for_each = length(local.passrole_service_list) > 0 ? [1] : []
    content {
      effect    = "Allow"
      actions   = ["iam:PassRole"]
      resources = ["*"]
      condition {
        test     = "StringLike"
        variable = "iam:PassedToService"
        values   = local.passrole_service_list
      }
    }
  }

  # Allow PassRole for specific listed roles
  dynamic "statement" {
    for_each = length(local.passrole_role_list) > 0 ? [1] : []
    content {
      effect    = "Allow"
      actions   = ["iam:PassRole"]
      resources = local.passrole_role_list
    }
  }

  source_policy_documents = compact([
    var.service_list.iam_permboundary.enforce ? data.aws_iam_policy_document.iam_permbounary.json : null,
    length(var.service_list.s3_readonly_buckets) > 0 ? data.aws_iam_policy_document.s3_readonly_buckets.json : null,
    length(var.service_list.ram_limited_sharing) > 0 ? data.aws_iam_policy_document.ram_limited_sharing.json : null,

    # If user has Lex, include limited lambda permissions if they don't also have Lambda already
    var.service_list.lex && !var.service_list.lambda ? data.aws_iam_policy_document.lex_lambda.json : null,

    # If user has ElastiCache, include VPC Endpoint permissions
    var.service_list.elasticache ? data.aws_iam_policy_document.elasticache_vpc_endpoints.json : null,
  ])
}

# If specified, minimize the policy and return that as a JSON object rather than the original policy
module "policy_minimizer" {
  count        = var.minimize_policy ? 1 : 0
  source       = "../policy-minimizer"
  input_policy = data.aws_iam_policy_document.policy.json
}

output "policy" {
  value = {
    json = try(module.policy_minimizer[0].policy, data.aws_iam_policy_document.policy.json)
    obj  = try(jsondecode(module.policy_minimizer[0].policy), jsondecode(data.aws_iam_policy_document.policy.json))
  }
}
