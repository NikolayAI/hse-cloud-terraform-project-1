# Main VPC network
resource "yandex_vpc_network" "main" {
  name        = local.network_name
  description = "Main VPC network for ${var.project_name} ${var.environment} environment"

  labels = local.common_tags
}

# Private subnet for internal resources
resource "yandex_vpc_subnet" "private" {
  name           = local.subnet_name
  zone           = var.yc_zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [local.final_subnet_cidr]
  description    = "Private subnet for application resources"

  labels = local.common_tags
}

# Boot disk for the virtual machine
resource "yandex_compute_disk" "boot_disk" {
  name        = local.disk_name
  zone        = var.yc_zone
  image_id    = data.yandex_compute_image.ubuntu.id
  size        = local.final_disk_size
  type        = "network-hdd"
  description = "Boot disk for ${local.vm_name}"

  labels = merge(local.common_tags, {
    component = "compute"
    resource  = "boot-disk"
  })
}

# Main application server
resource "yandex_compute_instance" "app_server" {
  name                      = local.vm_name
  hostname                  = replace(local.vm_name, "-", "")
  description               = "Main application server for ${var.project_name}"
  zone                      = var.yc_zone
  platform_id               = var.vm_platform_id
  allow_stopping_for_update = true

  resources {
    cores         = local.final_vm_cores
    memory        = local.final_vm_memory
    core_fraction = 100
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot_disk.id
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.private.id
    nat       = false
  }

  metadata = {
    user-data = "#cloud-config\nusers:\n  - name: ubuntu\n    groups: sudo\n    shell: /bin/bash\n    sudo: ['ALL=(ALL) NOPASSWD:ALL']"
  }

  labels = merge(local.common_tags, {
    component = "compute"
    resource  = "vm-instance"
    os        = "ubuntu"
  })

  depends_on = [yandex_vpc_subnet.private]
}

# Serverless YDB database
resource "yandex_ydb_database_serverless" "main" {
  name                = local.ydb_name
  location_id         = var.ydb_location_id
  description         = "Main serverless database for ${var.project_name}"
  deletion_protection = local.current_settings.deletion_protection

  labels = merge(local.common_tags, {
    component = "database"
    resource  = "ydb-serverless"
    type      = "serverless"
  })
}

# Service account for object storage access
resource "yandex_iam_service_account" "storage" {
  name        = local.service_account_name
  description = "Service account for object storage operations"
}

# IAM role binding for storage operations
resource "yandex_resourcemanager_folder_iam_member" "storage_editor" {
  folder_id = var.yc_folder_id
  role      = local.storage_role
  member    = "serviceAccount:${yandex_iam_service_account.storage.id}"

  depends_on = [yandex_iam_service_account.storage]
}

# Static access key for S3 API access
resource "yandex_iam_service_account_static_access_key" "storage" {
  service_account_id = yandex_iam_service_account.storage.id
  description        = "Static access key for object storage API access"

  depends_on = [yandex_iam_service_account.storage]
}

# Random suffix for bucket name uniqueness
resource "random_string" "bucket_suffix" {
  length  = 8
  special = false
  upper   = false
  numeric = true
  lower   = true

  keepers = {
    project     = var.project_name
    environment = var.environment
  }
}

# Object storage bucket
resource "yandex_storage_bucket" "main" {
  bucket     = "${local.bucket_name_prefix}-${random_string.bucket_suffix.result}"
  access_key = yandex_iam_service_account_static_access_key.storage.access_key
  secret_key = yandex_iam_service_account_static_access_key.storage.secret_key

  tags = merge(local.common_tags, {
    component = "storage"
    resource  = "s3-bucket"
  })

  depends_on = [
    yandex_resourcemanager_folder_iam_member.storage_editor,
    yandex_iam_service_account_static_access_key.storage
  ]
}