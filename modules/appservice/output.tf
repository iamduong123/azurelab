output "private_ip" {
  value = azurerm_private_endpoint.appservice_pe.private_service_connection[0].private_ip_address
}

output "hostname" {
  value = azurerm_linux_web_app.app.default_hostname
}
output "appservice_principal_id" {
  value = azurerm_linux_web_app.app.identity[0].principal_id
}