terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"

    }

  }
  required_version = "=1.17.2"
}

provider "azurerm" {
  resource_provider_registrations = "none"
  features {}
}