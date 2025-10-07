variable "name_prefix" {}
variable "resource_group_name" {}
variable "location" {}
variable "tags" {
  type = map(string)
}
variable "agw_subnet_id" {}
variable "frontend_fqdn" {}
variable "backend_fqdn" {}
variable "public_ip_id" {}
