variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project resource name"
  type        = string
  default     = "devops-cicd-pipeline"
}

variable "github_repository" {
  description = "GitHub repository in owner/repository format"
  type        = string
  default     = "Karthikk-1212/devops-cicd-pipeline"
}
