resource "azurerm_network_security_group" "app_nsg" {
  name                = var.nsg2-name
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

  security_rule {
    name                       = "Allow-SSH-From-WebVM"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "10.0.1.0/24"   
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "Allow-8080-From-WebVM"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "8080"
    source_address_prefix      = "10.0.1.4"  
    destination_address_prefix = "10.1.1.4"
  }
  security_rule {
   name                       = "Allow-HTTP"
   priority                   = 101
   direction                  = "Inbound"
   access                     = "Allow"
   protocol                   = "Tcp"
   source_port_range          = "*"
   destination_port_range     = "80"
   source_address_prefix      = "*"
   destination_address_prefix = "10.1.1.4"
  }
}

resource "azurerm_subnet_network_security_group_association" "app_subnet_nsg_assoc" {
  subnet_id                 = azurerm_subnet.subnet-2.id     
  network_security_group_id = azurerm_network_security_group.app_nsg.id
}
