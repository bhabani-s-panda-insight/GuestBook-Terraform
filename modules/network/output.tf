output "vnet_details" {
  description = "Vnet Details of the Infra"
  value       = azurerm_virtual_network.vnet_aka
}

output "subnet_ids" {
  description = "Subnet ID Details of the Infra"
  value = {
    for key, subnet in azurerm_subnet.subnet_aka :
    key => subnet.id
  }
}


