resource "azurerm_linux_virtual_machine" "app" {
  name                = var.vm-name1
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location
  size                = "Standard_B2ls_v2"
  computer_name = "app-name"
  admin_username      = var.username1
  network_interface_ids = [ azurerm_network_interface.app-nic.id]
  disable_password_authentication = false 
  admin_password = var.password1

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