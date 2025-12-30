resource "azurerm_subnet""subnet-3" {
    name             = "db-subnet"
    address_prefixes = ["10.0.4.0/24"]
    resource_group_name = azurerm_resource_group.rg1.name
    virtual_network_name = azurerm_virtual_network.vnet-2.name
}


############################
# NIC for DB VM
############################

resource "azurerm_network_interface" "db_nic" {
  name                = var.dbnic
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

  ip_configuration {
    name                          = "db-ipconfig"
    subnet_id                     = azurerm_subnet.subnet-3.id
    private_ip_address_allocation = "Dynamic"
  }
}

############################
# Linux VM for DB
############################

resource "azurerm_linux_virtual_machine" "db_vm" {
  name                = "dbvm-1"
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location
  size                = "Standard_B2ls_v2"

  admin_username      = var.username
  network_interface_ids = [azurerm_network_interface.db_nic.id]
  disable_password_authentication = false
  admin_password = var.password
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
