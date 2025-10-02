locals {
  efs_ro_allowed = [
    "elasticfilesystem:List*",
    "elasticfilesystem:Describe*",
  ] 
  
  efs_ro_denied = []
}