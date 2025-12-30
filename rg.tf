resource "azurerm_resource_group" "rg" {
    name = var.rg-name
    location = var.rg-location
  
}

resource "azurerm_resource_group" "rg1" {
    name = var.rg1-name
    location = var.rg1-location
  
}