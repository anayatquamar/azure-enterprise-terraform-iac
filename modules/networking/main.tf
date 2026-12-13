variable "rg_name" { type = string }
variable "location" { type = string }
variable "vnet_cidr" { type = string }

resource "azurerm_resource_group" "net" {
  name     = var.rg_name
  location = var.location
  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-enterprise-prod"
  location            = azurerm_resource_group.net.location
  resource_group_name = azurerm_resource_group.net.name
  address_space       = [var.vnet_cidr]
}
