locals {
  # Common naming convention
  name_prefix = "${var.project_name}-${var.environment}"

  # Common tags that will be applied to all resources
  common_tags = merge(var.common_tags, {
    environment = var.environment
    created_by  = "terraform"
  })

  # Network configuration
  network_name = "${local.name_prefix}-vpc"
  subnet_name  = "${local.name_prefix}-private-subnet"

  # VM configuration
  vm_name   = "${local.name_prefix}-${var.vm_name}"
  disk_name = "${local.name_prefix}-boot-disk"

  # Database configuration
  ydb_name = "${local.name_prefix}-${var.ydb_name}"

  # Storage configuration
  service_account_name = "${local.name_prefix}-storage-sa"
  bucket_name_prefix   = "${var.storage_bucket_prefix}-${var.environment}"

  # IAM configuration
  storage_role = "storage.admin"
}
