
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

resource "azurerm_monitor_diagnostic_setting" "diag_appgw" {
  name                       = "diag-appgw"
  target_resource_id         = var.app_gateway_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.la.id

  enabled_log { category = "ApplicationGatewayAccessLog" }
  enabled_log { category = "ApplicationGatewayPerformanceLog" }
  enabled_log { category = "ApplicationGatewayFirewallLog" }

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}
resource "azurerm_monitor_action_group" "ops" {
  name                = "ag-ops"
  resource_group_name = var.resource_group_name
  short_name          = "ops"

  email_receiver {
    name          = "primary"
    email_address = var.alert_email
  }
}


resource "azurerm_monitor_metric_alert" "appgw_unhealthy" {
  name                = "alert-appgw-unhealthy"
  resource_group_name = var.resource_group_name
  scopes              = [var.app_gateway_id]
  description         = "App Gateway has at least one unhealthy backend host for 5m"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"
  auto_mitigate       = true

  criteria {
    metric_namespace = "Microsoft.Network/applicationGateways"
    metric_name      = "UnhealthyHostCount"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 0
  }

  action {
    action_group_id = azurerm_monitor_action_group.ops.id
  }

}
resource "azurerm_monitor_metric_alert" "aca_cpu_high" {
  name                = "alert-aca-backend-cpu"
  resource_group_name = var.resource_group_name
  scopes              = [var.container_app_backend_id]
  description         = "ACA backend CPU > ~70% (of 0.5 core) for 5m"
  severity            = 3
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.App/containerApps"
    metric_name      = "UsageNanoCores"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 350000000
  }

  action {
    action_group_id = azurerm_monitor_action_group.ops.id
  }
}
resource "azurerm_monitor_metric_alert" "sql_dtu_high" {
  name                = "alert-sql-dtu"
  resource_group_name = var.resource_group_name
  scopes              = [var.sql_database_id]
  description         = "SQL DTU > 80% for 5m"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "dtu_consumption_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.ops.id
  }
}
resource "azurerm_monitor_metric_alert" "sql_cpu_high" {
  name                = "alert-sql-cpu"
  resource_group_name = var.resource_group_name
  scopes              = [var.sql_database_id]
  description         = "SQL CPU > 80% for 5m"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "cpu_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 80
  }

  action {
    action_group_id = azurerm_monitor_action_group.ops.id
  }
}