locals {
  sagemaker_allowed = [
    "sagemaker:*",
    "groundtruthlabeling:*",
    "sagemaker-mlflow:*",
    "sagemaker-geospatial:*",
  ]

  sagemaker_denied = [
    # Denied through SCPs
    # "sagemaker:CreateEdgeDeploymentPlan",
    # "sagemaker:CreateEdgeDeploymentStage",
    # "sagemaker:CreateEdgePackagingJob",
  ]
}

