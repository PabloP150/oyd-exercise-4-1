module "log_archive" {
  source = "./modules/log-archive"

  bucket_name = "oyd-ex41-logistics-logs-${random_id.suffix.hex}"
  environment = var.environment
}

module "user_events" {
  source = "./modules/user-events"

  table_name  = "oyd-ex41-user-events"
  environment = var.environment
}

resource "random_id" "suffix" {
  byte_length = 3
}
