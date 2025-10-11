variable "name_prefix" {
  description = "Short prefix for resource names (e.g., proj2-dev)"
  type        = string
}

variable "resource_group_name" {
  description = "Target resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "retention_days" {
  description = "Log Analytics retention"
  type        = number
  default     = 30
}

variable "app_gateway_id" {
  description = "Application Gateway resource ID for diagnostic settings"
  type        = string
}

variable "alert_email" {
  description = "Email for alert notifications"
  type        = string
}

variable "sql_database_id" {
  description = "Azure SQL Database resource ID for metric alerts"
  type        = string
}
variable "container_app_backend_id" {
  description = "Container App (backend) resource ID for CPU alert"
  type        = string
}