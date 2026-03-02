
resource "azurerm_network_security_group" "nsg-ex1" {
  name                = "suriNSG"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
}

resource "azurerm_virtual_network" "vnet-ex1" {
  name                = "surivnet1"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  address_space       = ["10.5.0.0/16"]

  # subnet {
  #   name             = "subnet1"
  #   address_prefixes = ["10.5.1.0/24"]
  #   security_group   = azurerm_network_security_group.nsg-ex1.id
  # }

  tags = {
    environment = "Production"
  }
}