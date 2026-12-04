#Vnet Details
variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = string
}

# Resource Group Details
variable "rg_name" {
  type = string
}
variable "rg_location" {
  type = string
}


# Subnet Details
variable "subnets" {
  type = map(object(
    {
      subnet_address_prefixes = list(string)
      nsg_key                 = optional(string, null)
    }
  ))
}


# NSG Details
variable "nsgs" {
  type = map(object({
    nsg_name = string
    rules = map(object({
      priority               = number
      destination_port_range = string
      source_address_prefix  = string
    }))
  }))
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


# Managed Disk Details
variable "disk_name" {
  type = string
}


# Key Vault Details
variable "kv_name" {
  type = string
}

# User Details
variable "user_object_id" {
  type = string
}

# Role Assignment Details
# variable "principal_ids" {
#   type = set(string)
# }