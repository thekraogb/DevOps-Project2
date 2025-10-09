output "appgw_health_alert_id" {
  value = azurerm_monitor_metric_alert.appgw_health.id
}

output "container_cpu_alert_id" {
  value = azurerm_monitor_metric_alert.container_cpu.id
}

# output "sql_utilization_alert_id" {
#   value = azurerm_monitor_metric_alert.sql_utilization.id
# }

output "action_group_id" {
  value = azurerm_monitor_action_group.main.id
}