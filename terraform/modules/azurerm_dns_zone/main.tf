resource "azurerm_private_dns_zone" "container_apps_zone" {
  name                = var.name_prefix  
  resource_group_name = var.resource_group_name
}

resource "azurerm_private_dns_zone_virtual_network_link" "link" {
  name                  = "${var.name_prefix}-dns-link"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.container_apps_zone.name
  virtual_network_id    = var.virtual_network_id
  registration_enabled  = true 
}

resource "azurerm_private_dns_a_record" "wildcard_record" {
  name                = "*"    
  zone_name           = azurerm_private_dns_zone.container_apps_zone.name
  resource_group_name = var.resource_group_name
  ttl                 = 300
  records             = [var.container_env_ip]  
}
