variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "app_gateway_resource_id" {
  description = "Resource ID of the Application Gateway"
  type        = string
}

variable "container_app_ids" {
  description = "List of container app resource IDs to monitor"
  type        = list(string)
}

variable "sql_server_resource_id" {
  description = "Resource ID of the SQL server"
  type        = string
}

variable "action_group_id" {
  description = "Action group ID for alerts notifications"
  type        = string
}

