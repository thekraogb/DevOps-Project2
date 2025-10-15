variable "name_prefix" {
  type        = string
  description = "Prefix for all VM-related resources"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "admin_username" {}      

variable "admin_password" {
  sensitive = true
}

variable "subnet_id" {
  type        = string
  description = "ID of the subnet"
}

variable "vm_size" {
  type        = string
  default     = "Standard_DS1_v2"
  description = "Size of the virtual machine"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags for the VM"
}