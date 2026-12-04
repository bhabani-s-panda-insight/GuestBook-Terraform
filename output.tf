output "object_id" {
  value     = data.azurerm_client_config.current.object_id
  sensitive = true
}


# output "debug_vm_principal_ids" {
#   value = module.compute.vm_principal_ids
# }