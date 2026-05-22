terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.70.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" { 
  features {}
}

resource "azurerm_resource_group" "hello" {
  for_each = {
    akansha="westus",
    wasi="eastus",
  }
  name     = each.key #["RG-dev","RG-sales","RG-QA"]
  location =each.value

}
