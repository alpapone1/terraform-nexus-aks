resource "nexus_security_user" "talend_updates_admin" {
  userid    = "talend-updates-admin"
  firstname = "talend-updates-admin"
  lastname  = "talend-updates-admin"
  email     = "talend-updates-admin@wbaoneit.com"
  password  = data.azurerm_key_vault_secret.nexus_talend_updates_admin_password.value
  roles = [
    nexus_security_role.talend_updates_admin.id
  ]
  status = "active"
}

resource "nexus_security_user" "talend_custom_libs_admin" {
  userid    = "talend-custom-libs-admin"
  firstname = "talend-custom-libs-admin"
  lastname  = "talend-custom-libs-admin"
  email     = "talend-custom-libs-admin@wbaoneit.com"
  password  = data.azurerm_key_vault_secret.nexus_talend_custom_libs_admin_password.value
  roles = [
    nexus_security_role.talend_custom_libs_admin.id
  ]
  status = "active"
}

resource "nexus_security_user" "it2a_talend_ice_admin" {
  userid    = "it2a-talend-ice-admin"
  firstname = "it2a-talend-ice-admin"
  lastname  = "it2a-talend-ice-admin"
  email     = "it2a-talend-ice-admin@wbaoneit.com"
  password  = data.azurerm_key_vault_secret.nexus_it2a_talend_ice_admin_password.value
  roles = [
    nexus_security_role.ice-it2a-talend-jobs_admin.id
  ]
  status = "active"
}

resource "nexus_security_user" "it2a_talend_ice_reader" {
  userid    = "it2a-talend-ice-reader"
  firstname = "it2a-talend-ice-reader"
  lastname  = "it2a-talend-ice-reader"
  email     = "it2a-talend-ice-reader@wbaoneit.com"
  password  = data.azurerm_key_vault_secret.nexus_it2a_talend_ice_reader_password.value
  roles = [
    nexus_security_role.ice_it2a_talend_jobs_snapshots_local.id,
    nexus_security_role.ice_it2a_talend_jobs_release_local.id
  ]
  status = "active"
}

resource "nexus_security_anonymous" "system" {
  enabled = false
}
