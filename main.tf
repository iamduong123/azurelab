resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# NETWORK
module "network" {
  source              = "./modules/network"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
}

# STORAGE
module "storage" {
  source              = "./modules/storage"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  storage_account_name = var.storage_account_name
  subnet_id            = module.network.private_endpoint_subnet
  blob_dns_zone_id = module.private_dns.blob_dns_id
  appservice_principle_id = module.appservice.appservice_principal_id
}

# SQL
module "sql" {
  source              = "./modules/sql"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name

  sql_server_name   = var.sql_server_name
  sql_database_name = var.sql_database_name
  admin_username    = var.sql_admin_username
  admin_password    = var.sql_admin_password

  subnet_id = module.network.private_endpoint_subnet
  sql_dns_zone_id = module.private_dns.sql_dns_id
}

# KEYVAULT
module "keyvault" {
  source              = "./modules/keyvault"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  keyvault_name       = var.keyvault_name
  subnet_id           = module.network.private_endpoint_subnet
  kv_dns_zone_id = module.private_dns.kv_dns_id
  sql_connection_string = var.sql_connection_string
}
# DNS ZONE
module "private_dns" {
  source              = "./modules/private_dns"
  resource_group_name = azurerm_resource_group.rg.name
  vnet_id             = module.network.vnet_id
}
# APP SERVICE
module "appservice" {
  source              = "./modules/appservice"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name

  app_service_name  = var.app_service_name
  service_plan_name = var.service_plan_name

  integration_subnet = module.network.integration_subnet
  subnet_id          = module.network.private_endpoint_subnet
  webapp_dns_zone_id = module.private_dns.webapp_dns_id

  app_settings = {
    KeyVaultUrl = module.keyvault.keyvault_uri

    AzureStorage__AccountName = module.storage.storage_account_name

    ConnectionStrings__DefaultConnection = "@Microsoft.KeyVault(SecretUri=${module.keyvault.sql_connection_secret_id})"
  }
}

# APPLICATION GATEWAY
module "appgateway" {
  source              = "./modules/appgateway"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name

  appgw_name = var.appgw_name

  subnet_id = module.network.appgw_subnet

  appservice_private_ip = module.appservice.private_ip
  backend_hostname      = module.appservice.hostname
  
}