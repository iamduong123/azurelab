variable "location" { type = string }
variable "resource_group_name" { type = string }

variable "sql_server_name" { type = string }
variable "sql_database_name" { type = string }

variable "admin_username" { type = string }
variable "admin_password" { type = string }

variable "subnet_id" { type = string }
variable "sql_dns_zone_id" {
  type = string
}