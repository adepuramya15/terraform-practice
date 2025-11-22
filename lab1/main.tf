locals {
  user_name     = "ramya"
  environment   = "DEV"
  prefix_lower  = lower(local.environment)
  full_filename = "${local.user_name}-${local.prefix_lower}.txt"
}

resource "local_file" "demo" {
  filename = local.full_filename
  content  = var.file_content
}

output "file_created" {
  value = local.full_filename
}
