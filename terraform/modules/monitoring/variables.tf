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
