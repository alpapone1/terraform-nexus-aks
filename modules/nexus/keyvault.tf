data "azurerm_key_vault" "kv" {
  name                = var.keyvault_name
  resource_group_name = var.keyvault_resource_group
}

data "azurerm_key_vault_secret" "nexus_talend_updates_admin_password" {
  name         = "nexus-talend-updates-admin-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}

data "azurerm_key_vault_secret" "nexus_talend_custom_libs_admin_password" {
  name         = "nexus-talend-custom-libs-admin-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}

data "azurerm_key_vault_secret" "nexus_it2a_talend_ice_admin_password" {
  name         = "nexus-it2a-talend-ice-admin-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}

data "azurerm_key_vault_secret" "nexus_it2a_talend_ice_reader_password" {
  name         = "nexus-it2a-talend-ice-reader-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}

data "azurerm_key_vault_secret" "nexus_ldap_password" {
  name         = "nexus-ldap-password"
  key_vault_id = data.azurerm_key_vault.kv.id
}
