output "integration_subnet" {
  value = azurerm_subnet.integration.id
}

output "private_endpoint_subnet" {
  value = azurerm_subnet.private.id
}

output "appgw_subnet" {
  value = azurerm_subnet.appgw.id
}
output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}