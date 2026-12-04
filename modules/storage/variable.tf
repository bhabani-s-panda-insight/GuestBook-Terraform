# Resource Group Details
variable "rg_name" {
  type = string
}
variable "rg_location" {
  type = string
}

# Managed Disk Details
variable "disk_name" {
  type = string
}

# VM ID 
variable "vm_id" {
  type = string
}