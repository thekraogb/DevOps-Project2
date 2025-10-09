output "app_gateway_id" {
  description = "Application Gateway ID"
  value       = azurerm_application_gateway.agw.id
}

output "id" {
  value = azurerm_application_gateway.agw.id
}