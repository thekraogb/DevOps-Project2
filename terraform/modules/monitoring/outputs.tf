output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.monitoring.id
}

output "frontend_ai_instrumentation_key" {
  value = azurerm_application_insights.frontend.instrumentation_key
}

output "backend_ai_instrumentation_key" {
  value = azurerm_application_insights.backend.instrumentation_key
}
