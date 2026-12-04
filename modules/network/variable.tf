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




