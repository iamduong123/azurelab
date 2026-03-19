resource "azurerm_service_plan" "plan" {
  name                = var.service_plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "app" {
  name                = var.app_service_name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.plan.id

  public_network_access_enabled = var.public_network_access_enabled

  site_config {
    always_on = var.always_on

    application_stack {
      dotnet_version = var.dotnet_version
    }

    # Required when accessing private resources
    vnet_route_all_enabled = false

    # Health check for Application Gateway
    health_check_path = "/health"
  }
  lifecycle {
    ignore_changes = [
      virtual_network_subnet_id
    ]
  }

  identity {
    type = "SystemAssigned"
  }
  app_settings = merge(
    {
      "WEBSITE_RUN_FROM_PACKAGE" = "1"
    },
    var.app_settings
  )
}

resource "azurerm_app_service_virtual_network_swift_connection" "integration" {
  app_service_id = azurerm_linux_web_app.app.id
  subnet_id      = var.integration_subnet
}
resource "azurerm_private_endpoint" "appservice_pe" {
  name                = "${var.app_service_name}-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.subnet_id

  private_service_connection {
    name                           = "appservice-connection"
    private_connection_resource_id = azurerm_linux_web_app.app.id
    subresource_names              = ["sites"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name = "webapp-dns"

    private_dns_zone_ids = [
      var.webapp_dns_zone_id
    ]
  }
}
