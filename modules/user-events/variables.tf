variable "table_name" {
  type        = string
  description = "Base name for the DynamoDB table (will be combined with environment to form the final table name)."
}

variable "environment" {
  type        = string
  description = "Deployment environment (e.g., dev, staging, prod). Used as a suffix in the table name and tag value."
}
