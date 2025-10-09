resource "azurerm_log_analytics_workspace" "monitoring" {
  name                = "log-analytics-${var.resource_group_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30

  tags = var.tags
}

resource "azurerm_application_insights" "frontend" {
  name                = "${var.resource_group_name}-frontend-ai"
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  workspace_id        = azurerm_log_analytics_workspace.monitoring.id
}

resource "azurerm_application_insights" "backend" {
  name                = "${var.resource_group_name}-backend-ai"
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type    = "web"
  workspace_id        = azurerm_log_analytics_workspace.monitoring.id
}
