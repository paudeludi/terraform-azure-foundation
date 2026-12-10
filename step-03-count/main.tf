resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "vnet" {
  count = var.vnet_count

  name                = "${var.vnet_name_prefix}-${count.index}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  address_space = [
    "10.${count.index}.0.0/16"
  ]
}

resource "azurerm_subnet" "subnet" {
  count = var.vnet_count

  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.vnet[count.index].name

  address_prefixes = [
    cidrsubnet(
      one(azurerm_virtual_network.vnet[count.index].address_space),
      8,
      1
    )
  ]
}