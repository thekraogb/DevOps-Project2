variable "name" {
  description = "Name of the Application Gateway"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for Application Gateway"
  type        = string
}

variable "frontend_fqdn" {
  description = "FQDN of frontend container app"
  type        = string
}

variable "backend_fqdn" {
  description = "FQDN of backend container app"
  type        = string
}

variable "sku_name" {
  description = "App Gateway SKU name"
  type        = string
  default     = "Standard_v2"
}

variable "sku_tier" {
  description = "App Gateway SKU tier"
  type        = string
  default     = "Standard_v2"
}

variable "capacity" {
  description = "Number of instances"
  type        = number
  default     = 2
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
  default     = {}
}

variable "public_ip_id" {
  type = string
}