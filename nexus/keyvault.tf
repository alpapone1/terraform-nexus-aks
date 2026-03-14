data "azurerm_key_vault" "kv" {
  name                = var.keyvault_name
  resource_group_name = var.keyvault_resource_group
}

data "azurerm_key_vault_secret" "nexus_admin_password" {
  name         = "nexus-admin-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}
