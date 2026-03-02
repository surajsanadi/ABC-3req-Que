output vm1-pub {
    description ="defining the virtuam machine1 public ip"
    value = azurerm_linux_virtual_machine.VM-ex1.public_ip_addresses
}

output vm1-priv {
    description ="defining the virtuam machine1 private ip"
    value = azurerm_linux_virtual_machine.VM-ex1.private_ip_addresses
}

output vm2-priv {
    description ="defining the virtuam machine1 private ip"
    value = azurerm_linux_virtual_machine.VM-ex1.private_ip_addresses
}