resource "azurerm_network_interface" "nic_aka" {
  for_each            = var.vms
  name                = "${each.value.vm_name}-nic"
  location            = var.rg_location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = each.value.public_ip != null ? azurerm_public_ip.pip_aka[each.key].id : null
  }
}

resource "azurerm_public_ip" "pip_aka" {
  for_each = {
    for key, vm in var.vms : key => vm
    if vm.public_ip != null
  }

  name                = each.value.public_ip
  resource_group_name = var.rg_name
  location            = var.rg_location
  allocation_method   = "Static"
}

resource "azurerm_linux_virtual_machine" "vm_aka" {
  for_each = var.vms

  name                = each.value.vm_name
  resource_group_name = var.rg_name
  location            = var.rg_location
  size                = each.value.vm_size
  admin_username      = var.admin_username
  network_interface_ids = [
    azurerm_network_interface.nic_aka[each.key].id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(pathexpand(var.public_key_path))
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  identity {
    type = "SystemAssigned"
  }
}