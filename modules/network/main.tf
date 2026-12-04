resource "azurerm_virtual_network" "vnet_aka" {
  name                = var.vnet_name
  location            = var.rg_location
  resource_group_name = var.rg_name
  address_space       = [var.address_space]
}

resource "azurerm_subnet" "subnet_aka" {
  for_each = var.subnets

  name                 = each.key
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet_aka.name
  address_prefixes     = each.value.subnet_address_prefixes
}

resource "azurerm_network_security_group" "nsg_aka" {
  for_each = var.nsgs

  name                = each.value.nsg_name
  location            = var.rg_location
  resource_group_name = var.rg_name

  dynamic "security_rule" {
    for_each = each.value.rules
    content {
      name                       = security_rule.key
      priority                   = security_rule.value.priority
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = "*"
    }
  }
}

resource "azurerm_subnet_network_security_group_association" "subnet_nsg_aka" {
  for_each = {
    for k, v in var.subnets : k => v
    if v.nsg_key != null
  }

  subnet_id                 = azurerm_subnet.subnet_aka[each.key].id
  network_security_group_id = azurerm_network_security_group.nsg_aka[each.value.nsg_key].id
}


