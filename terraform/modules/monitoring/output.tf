output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.la.id
}

output "log_analytics_workspace_customer_id" {
  value = azurerm_log_analytics_workspace.la.workspace_id
}

output "appinsights_frontend_connection_string" {
  sensitive = true
  value     = azurerm_application_insights.ai_frontend.connection_string
}

output "appinsights_backend_connection_string" {
  sensitive = true
  value     = azurerm_application_insights.ai_backend.connection_string
}
