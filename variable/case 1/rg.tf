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
  description = "Enter the RG value"
}

resource "azurerm_resource_group" "hello" {
  name     = var.name
  location = "West Europe"
}

