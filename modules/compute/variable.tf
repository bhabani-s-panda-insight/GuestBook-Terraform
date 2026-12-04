# Subnet Details
variable "subnet_ids" {
  type = map(string)
}


# Resource Group Details
variable "rg_name" {
  type = string
}
variable "rg_location" {
  type = string
}

variable "rg_id" {
  type = string
}

# VM Details
variable "vms" {
  type = map(object({
    vm_name    = string
    vm_size    = string
    subnet_key = string
    public_ip  = optional(string)
  }))
}

variable "admin_username" {
  type = string
}

variable "public_key_path" {
  type = string
}