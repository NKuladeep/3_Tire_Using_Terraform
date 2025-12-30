resource "azurerm_firewall_network_rule_collection" "allow_web" {
  name                = "allow-web-traffic"
  azure_firewall_name = azurerm_firewall.fw.name
  resource_group_name = azurerm_resource_group.rg.name
  priority            = 100
  action              = "Allow"

  rule {
    name                  = "http-https"
    source_addresses      = ["*"]
    destination_ports     = ["80", "443"]
    destination_addresses = ["*"]
    protocols             = ["TCP"]
  }
}
