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

  frontend_image = local.frontend_image
  backend_image  = local.backend_image

  backend_env_vars = {
    DB_HOST     = module.sql.db_host
    DB_PORT     = local.sql.db_port
    DB_NAME     = module.sql.db_name
    DB_USERNAME = module.sql.db_username
    DB_PASSWORD = module.sql.db_password
    DB_DRIVER   = "com.microsoft.sqlserver.jdbc.SQLServerDriver"
  }
}
resource "azurerm_public_ip" "agw_ip" {
  name                = "agw-pip"
  resource_group_name = module.resource_group.resource_group
  location            = local.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.tags
}

output "appgw_public_ip" {
  value = azurerm_public_ip.agw_ip.ip_address
}

module "app_gateway" {
  source              = "./modules/azurerm_gateway"
  name_prefix         = "burger-app"
  resource_group_name = module.resource_group.resource_group
  location            = local.location
  tags                = local.tags
  agw_subnet_id       = module.subnets["agw_subnet"].id
  frontend_fqdn       = module.container_app.frontend_fqdn
  backend_fqdn        = module.container_app.backend_fqdn
  public_ip_id        = azurerm_public_ip.agw_ip.id
}


module "monitoring" {
  source = "./modules/monitoring"

  resource_group_name = module.resource_group.resource_group
  location            = local.location
  tags                = local.tags
}
module "alerts" {
  source = "./modules/alerts"

  resource_group_name       = module.resource_group.resource_group
  app_gateway_resource_id   = module.app_gateway.id
  container_app_ids         = [module.container_app.frontend_id, module.container_app.backend_id]
  sql_server_resource_id    = module.sql.sql_server_id
  action_group_id           = azurerm_monitor_action_group.main.id
}