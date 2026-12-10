resource "azurerm_resource_group" "main" {
  name     = "rg-tf-step01-uks-001"
  location = "uksouth"
}

resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-tf-step01-001"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "subnet" {
  name                 = "snet-application"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}