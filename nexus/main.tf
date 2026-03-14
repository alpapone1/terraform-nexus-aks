terraform {
  required_version = ">= 1.5"

  backend "azurerm" {
    resource_group_name  = "terraform-test"
    storage_account_name = "terraformtest"
    container_name       = "nexus-terraform-state"
    use_azuread_auth     = true
    key                  = "terraform.tfstate"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.90.0"
    }
  }

}

provider "azurerm" {
  features {}
  subscription_id = var.azure_subscription_id
}


module "nexus" {
  source                  = "../modules/nexus"
  keyvault_name           = var.keyvault_name
  keyvault_resource_group = var.keyvault_resource_group
  nexus_url               = "https://nexus.contoso.internal"
  nexus_admin_password    = data.azurerm_key_vault_secret.nexus_admin_password.value
  azure_subscription_id   = var.azure_subscription_id
}
