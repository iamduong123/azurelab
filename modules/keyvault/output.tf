output "keyvault_uri" {
  value = azurerm_key_vault.kv.vault_uri
}
output "sql_connection_secret_id" {
  value = azurerm_key_vault_secret.sql_connection.id
}