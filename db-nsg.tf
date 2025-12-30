resource "azurerm_network_security_group" "db_nsg" {
  name                = "db-tier-nsg"
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

  # --------- Allow DB from App Subnet (3306) ----------
  security_rule {
    name                       = "Allow-App-To-DB-3306"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3306"
    source_address_prefix      = "10.1.1.0/24"   # App subnet CIDR
    destination_address_prefix = "10.2.1.0/24"
  }

  # --------- Deny Any Traffic from Web Subnet ----------
  security_rule {
    name                       = "Deny-Web-Subnet"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Deny"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "10.0.1.0/24"   # Web subnet CIDR
    destination_address_prefix = "10.2.1.0/24"
  }
}
resource "azurerm_subnet_network_security_group_association" "db_subnet_nsg_assoc" {
  subnet_id                 = azurerm_subnet.subnet-3.id     
  network_security_group_id = azurerm_network_security_group.db_nsg.id
}

