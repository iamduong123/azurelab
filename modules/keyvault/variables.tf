variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "keyvault_name" { type = string }
variable "subnet_id" { type = string }
variable "kv_dns_zone_id" {
  type = string
}
variable "sql_connection_string" {
  description = "SQL connection string for the application"
  type        = string
  sensitive   = true
}