# Network outputs
output "vpc_network_id" {
  description = "ID of the VPC network"
  value       = yandex_vpc_network.main.id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = yandex_vpc_subnet.private.id
}

output "private_subnet_cidr" {
  description = "CIDR block of the private subnet"
  value       = yandex_vpc_subnet.private.v4_cidr_blocks[0]
}

# Environment configuration outputs
output "environment" {
  description = "Current environment"
  value       = var.environment
}

output "environment_config" {
  description = "Environment-specific configuration used"
  value = {
    vm_cores     = local.final_vm_cores
    vm_memory    = local.final_vm_memory
    disk_size    = local.final_disk_size
    subnet_cidr  = local.final_subnet_cidr
    deletion_protection = local.current_settings.deletion_protection
  }
}

# VM outputs
output "vm_instance_id" {
  description = "ID of the virtual machine"
  value       = yandex_compute_instance.app_server.id
}

output "vm_fqdn" {
  description = "Fully qualified domain name of the VM"
  value       = yandex_compute_instance.app_server.fqdn
}

output "vm_internal_ip" {
  description = "Internal IP address of the VM"
  value       = yandex_compute_instance.app_server.network_interface.0.ip_address
}

output "boot_disk_id" {
  description = "ID of the boot disk"
  value       = yandex_compute_disk.boot_disk.id
}

# Database outputs
output "ydb_database_endpoint" {
  description = "YDB database endpoint"
  value       = yandex_ydb_database_serverless.main.ydb_api_endpoint
}

output "ydb_database_id" {
  description = "YDB database ID"
  value       = yandex_ydb_database_serverless.main.id
}

output "ydb_database_path" {
  description = "YDB database path"
  value       = yandex_ydb_database_serverless.main.database_path
}

# Storage outputs
output "storage_bucket_name" {
  description = "Name of the storage bucket"
  value       = yandex_storage_bucket.main.bucket
}

output "storage_bucket_domain" {
  description = "Domain name of the storage bucket"
  value       = yandex_storage_bucket.main.bucket_domain_name
}

output "service_account_id" {
  description = "ID of the service account for storage"
  value       = yandex_iam_service_account.storage.id
}

# Sensitive outputs (will be marked as sensitive)
output "storage_access_key" {
  description = "Access key for storage bucket"
  value       = yandex_iam_service_account_static_access_key.storage.access_key
  sensitive   = true
}

output "storage_secret_key" {
  description = "Secret key for storage bucket"
  value       = yandex_iam_service_account_static_access_key.storage.secret_key
  sensitive   = true
}
