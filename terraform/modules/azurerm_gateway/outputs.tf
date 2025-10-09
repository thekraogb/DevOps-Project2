output "public_ip" {
  description = "Public IP of the Application Gateway"
  value       = azurerm_public_ip.appgw_pip.ip_address
}

output "app_gateway_id" {
  description = "Application Gateway ID"
  value       = azurerm_application_gateway.agw.id
}

output "id" {
  value = azurerm_application_gateway.agw.id
}