output "environment_id" {
  description = "Container App Environment ID"
  value       = azurerm_container_app_environment.env.id
}

output "environment_ip" {
  description = "Container App Environment IP"
  value       = azurerm_container_app_environment.env.static_ip_address
}

output "env_default_domain" {
  value = azurerm_container_app_environment.env.default_domain
}

output "frontend_fqdn" {
  description = "Frontend container app FQDN"
  value       = azurerm_container_app.frontend.latest_revision_fqdn
}

output "backend_fqdn" {
  description = "Backend container app FQDN"
  value       = azurerm_container_app.backend.latest_revision_fqdn
}
output "frontend_id" {
  description = "Frontend Container App Resource ID"
  value       = azurerm_container_app.frontend.id
}

output "backend_id" {
  description = "Backend Container App Resource ID"
  value       = azurerm_container_app.backend.id
}
