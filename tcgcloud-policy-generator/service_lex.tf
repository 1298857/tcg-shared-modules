locals {
  lex_allowed = [
    "lex:Describe*",
    "lex:GenerateBotElement",
    "lex:Get*",
    "lex:List*",
    "lex:SearchAssociatedTranscripts",

    "lex:BatchCreateCustomVocabularyItem",
    "lex:BatchDeleteCustomVocabularyItem",
    "lex:BatchUpdateCustomVocabularyItem",
    "lex:BuildBotLocale",
    "lex:CreateBot",
    "lex:CreateBotAlias",
    "lex:CreateBotChannel",
    "lex:CreateBotLocale",
    "lex:CreateBotReplica",
    "lex:CreateBotVersion",
    "lex:CreateCustomVocabulary",
    "lex:CreateExport",
    "lex:CreateIntent",
    "lex:CreateIntentVersion",
    "lex:CreateResourcePolicy",
    "lex:CreateResourcePolicyStatement",
    "lex:CreateSlot",
    "lex:CreateSlotType",
    "lex:CreateSlotTypeVersion",
    "lex:CreateTestSet",
    "lex:CreateTestSetDiscrepancyReport",
    "lex:CreateUploadUrl",
    "lex:DeleteBot",
    "lex:DeleteBotAlias",
    "lex:DeleteBotChannel",
    "lex:DeleteBotChannelAssociation",
    "lex:DeleteBotLocale",
    "lex:DeleteBotReplica",
    "lex:DeleteBotVersion",
    "lex:DeleteCustomVocabulary",
    "lex:DeleteExport",
    "lex:DeleteImport",
    "lex:DeleteIntent",
    "lex:DeleteIntentVersion",
    "lex:DeleteResourcePolicy",
    "lex:DeleteResourcePolicyStatement",
    "lex:DeleteSession",
    "lex:DeleteSlot",
    "lex:DeleteSlotType",
    "lex:DeleteSlotTypeVersion",
    "lex:DeleteTestSet",
    "lex:DeleteUtterances",
    "lex:PostContent",
    "lex:PostText",
    "lex:PutBot",
    "lex:PutBotAlias",
    "lex:PutIntent",
    "lex:PutSession",
    "lex:PutSlotType",
    "lex:RecognizeText",
    "lex:RecognizeUtterance",
    "lex:StartBotRecommendation",
    "lex:StartBotResourceGeneration",
    "lex:StartConversation",
    "lex:StartImport",
    "lex:StartMigration",
    "lex:StartTestExecution",
    "lex:StartTestSetGeneration",
    "lex:StopBotRecommendation",
    "lex:TagResource",
    "lex:UntagResource",
    "lex:UpdateBot",
    "lex:UpdateBotAlias",
    "lex:UpdateBotLocale",
    "lex:UpdateBotRecommendation",
    "lex:UpdateCustomVocabulary",
    "lex:UpdateExport",
    "lex:UpdateIntent",
    "lex:UpdateResourcePolicy",
    "lex:UpdateSlot",
    "lex:UpdateSlotType",
    "lex:UpdateTestSet",

    "cloudwatch:GetMetricStatistics",
    "cloudwatch:DescribeAlarms",
    "cloudwatch:DescribeAlarmsForMetric",
    "kms:DescribeKey",
    "kms:ListAliases",
    "lambda:GetPolicy",
    "lambda:ListFunctions",
    "polly:DescribeVoices",
    "polly:SynthesizeSpeech",
    "kendra:ListIndices",
    "iam:ListRoles",
    "s3:ListAllMyBuckets",
    "logs:DescribeLogGroups",
    "s3:GetBucketLocation",
  ]
  lex_denied = []

  lex_slr = [
    "arn:aws:iam::*:role/aws-service-role/lex.amazonaws.com/*",
    "arn:aws:iam::*:role/aws-service-role/channels.lex.amazonaws.com/*",
    "arn:aws:iam::*:role/aws-service-role/lexv2.amazonaws.com/*",
    "arn:aws:iam::*:role/aws-service-role/channels.lexv2.amazonaws.com/*",
  ]
}

###############################################
# Allow Lex users to manage Lambda Perms
###############################################
data "aws_iam_policy_document" "lex_lambda" {
  statement {
    effect = "Allow"
    actions = [
      "lambda:AddPermission",
      "lambda:RemovePermission"
    ]
    resources = ["arn:aws:lambda:*:*:function:AmazonLex*"]
    condition {
      test     = "StringEquals"
      variable = "lambda:Principal"
      values   = ["lex.amazonaws.com"]
    }
  }
}

