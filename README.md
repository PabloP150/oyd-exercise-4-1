# oyd-exercise-4-1 — Log Archive and User Event Ledger

Terraform configuration for the storage layer of a logistics platform. Two standalone, reusable modules are provisioned from a single root module:

- `modules/log-archive/` — S3 bucket for archiving application logs (versioning, SSE-S3, lifecycle expiration of noncurrent versions, deny non-SSL bucket policy).
- `modules/user-events/` — DynamoDB table for tracking user events (PAY_PER_REQUEST, GSI `order-status-index`, TTL, server-side encryption).

## Repository layout

```
.
├── provider.tf
├── variables.tf
├── main.tf
├── outputs.tf
├── terraform.tfvars
├── modules/
│   ├── log-archive/
│   │   ├── variables.tf
│   │   ├── main.tf
│   │   └── outputs.tf
│   └── user-events/
│       ├── variables.tf
│       ├── main.tf
│       └── outputs.tf
└── evidence/
    ├── state-list.txt
    └── outputs.txt
```

## Usage

```bash
terraform init
terraform apply -var-file=terraform.tfvars
```

Tear down when finished:

```bash
terraform destroy -var-file=terraform.tfvars
```

## Evidence

Captured after a successful `terraform apply -var-file=terraform.tfvars` against AWS account `010526283195` in region `us-west-2`.

### `evidence/state-list.txt`

```
random_id.suffix
module.log_archive.data.aws_iam_policy_document.deny_insecure_transport
module.log_archive.aws_s3_bucket.this
module.log_archive.aws_s3_bucket_lifecycle_configuration.this
module.log_archive.aws_s3_bucket_policy.this
module.log_archive.aws_s3_bucket_server_side_encryption_configuration.this
module.log_archive.aws_s3_bucket_versioning.this
module.user_events.aws_dynamodb_table.this
```

### `evidence/outputs.txt`

```
events_table_arn = "arn:aws:dynamodb:us-west-2:010526283195:table/oyd-ex41-user-events-dev"
events_table_name = "oyd-ex41-user-events-dev"
log_bucket_arn = "arn:aws:s3:::oyd-ex41-logistics-logs-331704-dev"
log_bucket_name = "oyd-ex41-logistics-logs-331704-dev"
```
