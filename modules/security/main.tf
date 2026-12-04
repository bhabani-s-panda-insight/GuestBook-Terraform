resource "azurerm_key_vault" "kv_aka" {
  name                        = var.kv_name
  location                    = var.rg_location
  resource_group_name         = var.rg_name
  rbac_authorization_enabled  = true
  enabled_for_disk_encryption = true
  tenant_id                   = var.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  sku_name = "standard"
}


resource "azurerm_role_assignment" "role_assignment_aka" {

  for_each = toset([
    var.user_object_id,                          # User Identity Access (For manual creation of secrets)
    data.azurerm_client_config.current.object_id # Service Prinicpal Access
  ])

  scope                = var.rg_id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = each.value
}

resource "azurerm_role_assignment" "vm_secret_reader" {
  for_each = var.vm_principal_ids

  scope                = azurerm_key_vault.kv_aka.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = each.value
}