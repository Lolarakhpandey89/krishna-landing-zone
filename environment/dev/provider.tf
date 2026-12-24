terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
  subscription_id = "3520dd90-53b7-40a1-9eb1-4bd8d80a3085"
  tenant_id       = "d71986e9-fcf5-4f75-a7d0-f2d06a465d6c"
}