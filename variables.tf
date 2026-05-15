variable "environment" {
  type        = string
  description = "Deployment environment used by all modules (e.g., dev, staging, prod)."
}

variable "region" {
  type        = string
  description = "AWS region where all resources will be provisioned."
}
