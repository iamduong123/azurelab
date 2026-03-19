variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "app_service_name" {
  description = "App Service name"
  type        = string
}

variable "service_plan_name" {
  description = "App Service plan name"
  type        = string
}

variable "storage_account_name" {
  description = "Storage account name"
  type        = string
}

variable "sql_server_name" {
  description = "SQL server name"
  type        = string
}

variable "sql_database_name" {
  description = "SQL database name"
  type        = string
}

variable "sql_admin_username" {
  type = string
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "keyvault_name" {
  type = string
}
variable "appgw_name" {
  type = string
}
variable "sql_connection_string" {
  type      = string
  sensitive = true
}
