resource "azurerm_storage_account" "storage" {
  name                     = var.storage_account_name
  location                 = var.location
  resource_group_name      = var.resource_group_name
  account_tier             = "Standard"
  account_replication_type = "LRS"

  public_network_access_enabled = false
}

resource "azurerm_private_endpoint" "storage_pe" {
  name                = "${var.storage_account_name}-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "storage-connection"
    private_connection_resource_id = azurerm_storage_account.storage.id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name = "blob-dns"

    private_dns_zone_ids = [
      var.blob_dns_zone_id
    ]
  }
}
resource "azurerm_role_assignment" "app_blob_access" {
  scope = azurerm_storage_account.storage.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id = var.appservice_principle_id
}
