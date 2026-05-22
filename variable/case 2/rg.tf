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
  default = "sachine"
}

variable "location" {
  default = "eastus"
}
resource "azurerm_resource_group" "hello" {
  
  name     = var.name
  location = var.location
}

