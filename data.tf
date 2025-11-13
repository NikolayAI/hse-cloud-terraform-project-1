# Get the latest Ubuntu 22.04 LTS image
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

# Get information about the current folder
data "yandex_resourcemanager_folder" "current" {
  folder_id = var.yc_folder_id
}
