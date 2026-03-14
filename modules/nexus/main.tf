terraform {
  required_version = ">= 1.5"

  required_providers {
    nexus = {
      source  = "datadrivers/nexus"
      version = "1.22.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "3.90.0"
    }
  }
}

provider "nexus" {
  password = var.nexus_admin_password
  url      = var.nexus_url
  username = "admin"
}

provider "azurerm" {
  features {}
  subscription_id = var.azure_subscription_id
}
