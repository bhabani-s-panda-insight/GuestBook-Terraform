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

# Key Vault Details
variable "kv_name" {
  type = string
}

variable "tenant_id" {
  type = string
}


# User Details
variable "user_object_id" {
  type = string
}

# VM Roles Details
variable "vm_principal_ids" {
  type = map(string)
}