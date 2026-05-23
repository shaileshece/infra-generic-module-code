terraform {
  required_version = "1.13.3"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.40.0"
    }
  }
}
provider "azurerm" {
  features {}
  subscription_id = "1e4f7c75-847c-48f7-b236-218b82663529"
}
