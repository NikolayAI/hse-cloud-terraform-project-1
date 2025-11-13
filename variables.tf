variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "infra-stage"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "yc_folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
  
  validation {
    condition     = can(regex("^[a-z0-9]+$", var.yc_folder_id))
    error_message = "Folder ID must contain only lowercase letters and numbers."
  }
}

variable "yc_zone" {
  description = "Yandex Cloud availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "vpc_name" {
  description = "Name for VPC network"
  type        = string
  default     = "main-vpc"
}

variable "subnet_cidr" {
  description = "CIDR block for private subnet"
  type        = string
  default     = "192.168.10.0/24"

  validation {
    condition     = can(cidrhost(var.subnet_cidr, 0))
    error_message = "Subnet CIDR must be a valid IPv4 CIDR block."
  }
}

variable "vm_name" {
  description = "Name for the virtual machine"
  type        = string
  default     = "app-server"
}

variable "vm_platform_id" {
  description = "Platform ID for the VM"
  type        = string
  default     = "standard-v3"
}

variable "vm_cores" {
  description = "Number of CPU cores for VM"
  type        = number
  default     = 4

  validation {
    condition     = contains([2, 4, 6, 8], var.vm_cores)
    error_message = "VM cores must be one of: 2, 4, 6, 8."
  }
}

variable "vm_memory" {
  description = "Amount of memory for VM in GB"
  type        = number
  default     = 8

  validation {
    condition     = var.vm_memory >= 2 && var.vm_memory <= 64
    error_message = "VM memory must be between 2 and 64 GB."
  }
}

variable "disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 15

  validation {
    condition     = var.disk_size >= 10 && var.disk_size <= 1000
    error_message = "Disk size must be between 10 and 1000 GB."
  }
}

variable "ydb_name" {
  description = "Name for YDB database"
  type        = string
  default     = "main-database"
}

variable "ydb_location_id" {
  description = "Location for YDB database"
  type        = string
  default     = "ru-central1"
}

variable "storage_bucket_prefix" {
  description = "Prefix for storage bucket name"
  type        = string
  default     = "app-storage"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.storage_bucket_prefix))
    error_message = "Bucket prefix must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    project    = "infra-stage"
    managed_by = "terraform"
  }
}
