variable "name_prefix" {
  description = "Prefix for DNS resources"
  type        = string
  default = "azurecontainerapps.io"
}

variable "resource_group_name" {
  description = "Resource group for the private DNS zone"
  type        = string
}

variable "virtual_network_id" {
  description = "ID of the virtual network to link"
  type        = string
}

variable "container_env_ip" {
  
}


