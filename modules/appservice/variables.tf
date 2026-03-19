variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "app_service_name" { type = string }
variable "service_plan_name" { type = string }
variable "integration_subnet" { type = string }
variable "subnet_id" { type = string }
variable "webapp_dns_zone_id" {
  type = string
}
variable "public_network_access_enabled" {
  description = "Allow public access to App Service"
  type        = bool
  default     = false
}
variable "always_on" {
  description = "Keep app always running"
  type        = bool
  default     = false
}
variable "dotnet_version" {
  description = ".NET runtime version"
  type        = string
  default     = "8.0"
}
variable "app_settings" {
  description = "Environment variables for App Service"
  type        = map(string)
  default     = {}
}