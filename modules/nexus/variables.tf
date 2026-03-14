variable "keyvault_resource_group" {
  description = "Key Vault Resource Group"
  type        = string
}

variable "keyvault_name" {
  description = "Key Vault Name"
  type        = string
}

variable "nexus_url" {
  description = "Nexus URL"
  type        = string
}

variable "nexus_admin_password" {
  description = "Nexus Admin Password"
  type        = string
  sensitive   = true
}

variable "azure_subscription_id" {
  description = "Subscription ID"
  type        = string
}
