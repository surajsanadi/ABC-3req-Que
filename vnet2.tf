
resource "azurerm_network_security_group" "nsg-ex2" {
  name                = "suriNSG2"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
}

resource "azurerm_virtual_network" "vnet-ex2" {
  name                = "surivnet2"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  address_space       = ["10.15.0.0/16"]
  
#   subnet {
#     name             = "subnet2"
#     address_prefixes = ["10.15.2.0/24"]
#     security_group   = azurerm_network_security_group.nsg-ex2.id
#   }

  tags = {
    environment = "Production"
  }
}