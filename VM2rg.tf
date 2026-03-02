resource "azurerm_subnet" "subnet-ex2" {
  name                 = "suri-snet2"
  resource_group_name  = azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.vnet-ex2.name
  address_prefixes     = ["10.15.2.0/24"]
}

resource "azurerm_network_interface" "NIC-ex2" {
  name                = "suri-nic2"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet-ex2.id
    private_ip_address_allocation = "static"
  }
}

resource "azurerm_linux_virtual_machine" "VM-ex2" {
  name                = "ABC-VM2"
  resource_group_name = azurerm_resource_group.example.name
  location            = azurerm_resource_group.example.location
  size                = "Standard_D2as_v5"
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.NIC-ex2.id,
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

resource "azurerm_network_interface_security_group_association" "nic-nsg-ex2" {
  network_interface_id      = azurerm_network_interface.NIC-ex2.id
  network_security_group_id = azurerm_network_security_group.nsg-ex2.id
}