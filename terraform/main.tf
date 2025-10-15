module "resource_group" {
  source   = "./modules/azurerm_resource_group"
  name     = local.resource_group_name
  location = local.location
}

module "vnet" {
  source              = "./modules/azurerm_vnet"
  name                = local.vnet_name
  resource_group_name = module.resource_group.resource_group
  location            = local.location
  address_space       = local.address_space
}

module "subnets" {
  source              = "./modules/azurerm_subnets"
  for_each            = local.subnet
  name                = each.key
  resource_group_name = module.resource_group.resource_group
  vnet_name           = module.vnet.virtual_network
  address_prefixes    = each.value.address_space
  location            = local.location
  nsg_rules           = lookup(each.value, "nsg_rules", [])
}

module "public_ip" {
  source = "./modules/azurerm_public_ip"
  name = "app-agw"
  resource_group_name = module.resource_group.resource_group
  location = local.location
  tags = local.tags
}

module "app_gateway" {
  source              = "./modules/azurerm_gateway"
  name                = "burger-app-agw"
  resource_group_name = module.resource_group.resource_group
  location            = local.location
  tags                = local.tags
  subnet_id           = module.subnets["agw_subnet"].id
  public_ip_id        = module.public_ip.id
  frontend_fqdn       = module.container_app.frontend_fqdn
  backend_fqdn        = module.container_app.backend_fqdn  
}

module "sql" {
  source              = "./modules/azurerm_sql"
  resource_group_name = module.resource_group.resource_group
  location            = local.location
  db_name             = local.sql.db_name
  admin_login         = local.sql.admin_user
  admin_password      = local.sql.admin_password
  subnet_id           = module.subnets["db_subnet"].id
  vnet_id             = module.vnet.virtual_network_id
}

module "container_app" {
  source = "./modules/azurerm_container_apps"
  name_prefix              = "burger-app"
  resource_group_name      = module.resource_group.resource_group
  location                 = local.location
  infrastructure_subnet_id = module.subnets["containers_subnet"].id
  log_analytics_workspace_id = module.monitoring.log_analytics_workspace_id
frontend_env_vars = {
  VITE_APPINSIGHTS_CONNECTION_STRING = module.monitoring.appinsights_frontend_connection_string
}
  frontend_image = local.frontend_image
  backend_image  = local.backend_image

  backend_env_vars = {
    APPLICATIONINSIGHTS_CONNECTION_STRING = module.monitoring.appinsights_backend_connection_string
    DB_HOST     = module.sql.db_host
    DB_PORT     = local.sql.db_port
    DB_NAME     = module.sql.db_name
    DB_USERNAME = module.sql.db_username
    DB_PASSWORD = module.sql.db_password
    DB_DRIVER   = "com.microsoft.sqlserver.jdbc.SQLServerDriver"
  }
  api_base_url = module.public_ip.ip
}

module "private_dns_zone" {
  source                    = "./modules/azurerm_dns_zone"
  resource_group_name       = module.resource_group.resource_group
  virtual_network_id        = module.vnet.virtual_network_id
  container_env_ip          = module.container_app.environment_ip
}
module "monitoring" {
  source              = "./modules/monitoring"
  name_prefix         = "monitoring_module"
  resource_group_name =  module.resource_group.resource_group
  location            = local.location
  retention_days      = 30
  app_gateway_id      = module.app_gateway.app_gateway_id
  alert_email               = "hsbxkdie@gmail.com"
  sql_database_id           = module.sql.database_id
  container_app_backend_id  = module.container_app.backend_id
}


