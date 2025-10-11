output "resource_group_name" {
  value = module.resource_group.resource_group
}

output "vnet_name" {
  value = module.vnet.virtual_network
}


output "frontend_fqdn" {
  value = module.container_app.frontend_fqdn
}

output "backend_fqdn" {
  value = module.container_app.backend_fqdn
}

output "public_ip" {
  value       = module.public_ip.ip
}

output "log_analytics_workspace_id" {
  value = module.monitoring.log_analytics_workspace_id
}

output "log_analytics_workspace_customer_id" {
  value = module.monitoring.log_analytics_workspace_customer_id
}

output "appinsights_frontend_connection_string" {
  sensitive = true
  value     = module.monitoring.appinsights_frontend_connection_string
}

output "appinsights_backend_connection_string" {
  sensitive = true
  value     = module.monitoring.appinsights_backend_connection_string
}
