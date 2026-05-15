variable "bucket_name" {
  type        = string
  description = "Base name for the S3 bucket (will be combined with environment to form the final bucket name)."
}

variable "environment" {
  type        = string
  description = "Deployment environment (e.g., dev, staging, prod). Used as a suffix in the bucket name and tag value."
}

variable "log_prefix" {
  type        = string
  description = "Object key prefix that the lifecycle rule applies to."
  default     = "logs/"
}
