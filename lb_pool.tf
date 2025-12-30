resource "azurerm_network_interface_backend_address_pool_association" "web_lb_assoc" {
  network_interface_id    = azurerm_network_interface.web-nic.id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.web_pool.id
}
