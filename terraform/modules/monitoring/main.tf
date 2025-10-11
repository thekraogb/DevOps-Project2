
resource "azurerm_log_analytics_workspace" "la" {
  name                = "analytic-law"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = var.retention_days
}

# Application Insights (Frontend) 
resource "azurerm_application_insights" "ai_frontend" {
  name                = "analytic-ai-frontend"
  location            = var.location
  resource_group_name = var.resource_group_name

  workspace_id     = azurerm_log_analytics_workspace.la.id
  application_type = "web"
}

# Application Insights (Backend) 
resource "azurerm_application_insights" "ai_backend" {
  name                = "appinsight-ai-backend"
  location            = var.location
  resource_group_name = var.resource_group_name

  workspace_id     = azurerm_log_analytics_workspace.la.id
  application_type = "web"
}
