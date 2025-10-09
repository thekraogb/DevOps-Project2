# App Gateway Backend Health Alert
resource "azurerm_monitor_metric_alert" "appgw_health" {
  name                = "${var.resource_group_name}-appgw-health-alert"
  resource_group_name = var.resource_group_name
  scopes              = [var.app_gateway_resource_id]
  description         = "Alert if App Gateway backend health < 100%"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.Network/applicationGateways"
    metric_name      = "UnhealthyHostCount"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 0
  }

  action {
    action_group_id = var.action_group_id
  }
}

# Container App CPU Alert
resource "azurerm_monitor_metric_alert" "container_cpu" {
  name                = "${var.resource_group_name}-container-cpu-alert"
  resource_group_name = var.resource_group_name
  scopes              = var.container_app_ids
  description         = "Alert if container CPU > 70%"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"

  criteria {
    metric_namespace = "Microsoft.App/containerApps"
    metric_name      = "CpuUsage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 70
  }

  action {
    action_group_id = var.action_group_id
  }
}

resource "azurerm_monitor_action_group" "main" {
  name                = "main-action-group"
  resource_group_name = var.resource_group_name
  short_name          = "alerts"

  email_receiver {
    name          = "khalid"
    email_address = "khalid@ironhack.com"
  }
}
# SQL Database Utilization Alert
# resource "azurerm_monitor_metric_alert" "sql_utilization" {
#   name                = "${var.resource_group_name}-sql-utilization-alert"
#   resource_group_name = var.resource_group_name
#   scopes              = [var.sql_server_resource_id]
#   description         = "Alert if SQL utilization > 80%"
#   severity            = 2
#   frequency           = "PT1M"
#   window_size         = "PT5M"

#   criteria {
#     metric_namespace = "Microsoft.Sql/servers"
#     metric_name      = "cpu_percent"
#     aggregation      = "Average"
#     operator         = "GreaterThan"
#     threshold        = 80
#   }

#   action {
#     action_group_id = var.action_group_id
#   }
# }
