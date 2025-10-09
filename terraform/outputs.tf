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
  value       = module.app_gateway.public_ip
}

