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
    rg1={
        name="Akansha1"
        location="westus"
        managed_by="terraform"
    }
    rg2={
        name="wasi1"
        location="westus"
        managed_by="terraform"
    }
  }
  name     = each.value.name #["RG-dev","RG-sales","RG-QA"]
  location =each.value.location
  managed_by = each.value.managed_by
}
