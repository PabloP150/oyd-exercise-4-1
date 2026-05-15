output "log_bucket_name" {
  description = "Name of the S3 bucket created by the log-archive module."
  value       = module.log_archive.bucket_name
}

output "log_bucket_arn" {
  description = "ARN of the S3 bucket created by the log-archive module."
  value       = module.log_archive.bucket_arn
}

output "events_table_name" {
  description = "Name of the DynamoDB table created by the user-events module."
  value       = module.user_events.table_name
}

output "events_table_arn" {
  description = "ARN of the DynamoDB table created by the user-events module."
  value       = module.user_events.table_arn
}
