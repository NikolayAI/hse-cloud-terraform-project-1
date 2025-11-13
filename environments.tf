locals {
  # Environment-specific VM configurations
  vm_configs = {
    dev = {
      cores     = 2
      memory    = 4
      disk_size = 15
    }
    staging = {
      cores     = 4
      memory    = 8
      disk_size = 20
    }
    prod = {
      cores     = 8
      memory    = 16
      disk_size = 50
    }
  }
  
  # Environment-specific network configurations
  network_configs = {
    dev = {
      subnet_cidr = "10.1.0.0/24"
    }
    staging = {
      subnet_cidr = "10.2.0.0/24"
    }
    prod = {
      subnet_cidr = "10.3.0.0/24" 
    }
  }
  
  # Get current environment configuration
  current_vm_config = local.vm_configs[var.environment]
  current_network_config = local.network_configs[var.environment]
  
  # Override defaults with environment-specific values if not explicitly set
  final_vm_cores = var.vm_cores != 4 ? var.vm_cores : local.current_vm_config.cores
  final_vm_memory = var.vm_memory != 8 ? var.vm_memory : local.current_vm_config.memory
  final_disk_size = var.disk_size != 15 ? var.disk_size : local.current_vm_config.disk_size
  final_subnet_cidr = var.subnet_cidr != "192.168.10.0/24" ? var.subnet_cidr : local.current_network_config.subnet_cidr
  
  # Environment-specific resource limits and settings
  environment_settings = {
    dev = {
      deletion_protection = false
      backup_retention   = 7
      monitoring_enabled = false
    }
    staging = {
      deletion_protection = false
      backup_retention   = 14
      monitoring_enabled = true
    }
    prod = {
      deletion_protection = true
      backup_retention   = 30
      monitoring_enabled = true
    }
  }
  
  current_settings = local.environment_settings[var.environment]
}
