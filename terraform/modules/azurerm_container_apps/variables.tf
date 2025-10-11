variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "infrastructure_subnet_id" {
  description = "Subnet ID for container environment"
  type        = string
}

variable "frontend_image" {
  description = "Container image for the frontend app"
  type        = string
}

variable "backend_image" {
  description = "Container image for the backend app"
  type        = string
}

variable "frontend_env_vars" {
  description = "Environment variables for the frontend container"
  type        = map(string)
  default     = {}
}

variable "backend_env_vars" {
  description = "Environment variables for the backend container"
  type        = map(string)
  default     = {}
}

variable "api_base_url" {
  description = "The base URL of the backend API"
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "LAW ID for Container Apps Environment diagnostics"
  type        = string
}
