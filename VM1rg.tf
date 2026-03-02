resource "azurerm_subnet" "subnet-ex1" {
  name                 = "suri-snet1"
  resource_group_name  = azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.vnet-ex1.name
  address_prefixes     = ["10.5.1.0/24"]
}

resource "azurerm_public_ip" "pubip-ex1" {
  name                = "suri-public-ip"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  allocation_method   = "Static"

  tags = {
    environment = "Testing"
  }
}

resource "azurerm_network_interface" "NIC-ex1" {
  name                = "suri-nic1"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet-ex1.id
    private_ip_address_allocation = "static"
    public_ip_address_id = azurerm_public_ip.pubip-ex1.ip_address
  }
}

resource "azurerm_linux_virtual_machine" "VM-ex1" {
  name                = "ABC-VM1"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  size                = "Standard_D2ls_v5"
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.NIC-ex1.id,
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("~/.ssh/id_rsa.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

resource "azurerm_network_interface_security_group_association" "nic-nsg-ex1" {
  network_interface_id      = azurerm_network_interface.NIC-ex1.id
  network_security_group_id = azurerm_network_security_group.nsg-ex1.id
}
