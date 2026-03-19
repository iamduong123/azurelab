output "webapp_dns_id" {
  value = azurerm_private_dns_zone.webapp.id
}

output "sql_dns_id" {
  value = azurerm_private_dns_zone.sql.id
}

output "blob_dns_id" {
  value = azurerm_private_dns_zone.blob.id
}

output "kv_dns_id" {
  value = azurerm_private_dns_zone.kv.id
}