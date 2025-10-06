output "environment_id" {
  description = "Container App Environment ID"
  value       = azurerm_container_app_environment.env.id
}

output "frontend_fqdn" {
  description = "Frontend container app FQDN"
  value       = azurerm_container_app.frontend.latest_revision_fqdn
}

output "backend_fqdn" {
  description = "Backend container app FQDN"
  value       = azurerm_container_app.backend.latest_revision_fqdn
}