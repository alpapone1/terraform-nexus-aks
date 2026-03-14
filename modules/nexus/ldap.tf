resource "nexus_security_ldap" "ldap-setup" {
  auth_password                  = data.azurerm_key_vault_secret.nexus_ldap_password.key_vault_id
  auth_schema                    = "SIMPLE"
  auth_username                  = "CN=svcdev,OU=Services-Account,DC=contoso,DC=internal"
  connection_retry_delay_seconds = 300
  connection_timeout_seconds     = 60
  group_type                     = "dynamic"
  host                           = "test-ilb.contoso.internal"
  ldap_groups_as_roles           = true
  max_incident_count             = 3
  name                           = "contoso.internal"
  port                           = 636
  protocol                       = "LDAPS"
  search_base                    = "DC=contoso,DC=internal"
  user_base_dn                   = "OU=Organisation"
  user_email_address_attribute   = "mail"
  user_id_attribute              = "sAMAccountName"
  user_member_of_attribute       = "memberOf"
  user_object_class              = "user"
  user_real_name_attribute       = "cn"
  user_subtree                   = true
}
