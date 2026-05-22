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
 type = list(string)
}
  

  #for_each+list

resource "azurerm_resource_group" "hello" {
  for_each = toset(var.name)
  name     = each.value
  location = "eastus"
}

variable "rg" {
  type = map(string)
  
}
resource "azurerm_resource_group" "hello1" {
  for_each = var.rg
  name     = each.key
  location = each.value
}


