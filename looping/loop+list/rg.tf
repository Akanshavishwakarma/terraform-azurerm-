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



variable "name" {
  type=list(string)  #["RG-dev","RG-sales","RG-QA"]
}

resource "azurerm_resource_group" "hello" {
  for_each = toset(["RG-dev","RG-sales","RG-QA"])
  name     = each.value#["RG-dev","RG-sales","RG-QA"]
  location = "westus"
}

