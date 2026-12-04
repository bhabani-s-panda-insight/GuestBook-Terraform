resource "azurerm_managed_disk" "managed_disk_aka" {
  name                 = var.disk_name
  location             = var.rg_location
  resource_group_name  = var.rg_name
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 32
}


resource "azurerm_virtual_machine_data_disk_attachment" "disk_attach_aka" {
  managed_disk_id    = azurerm_managed_disk.managed_disk_aka.id
  virtual_machine_id = var.vm_id
  lun                = 0
  caching            = "ReadOnly"
}
