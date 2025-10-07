resource "azurerm_application_gateway" "agw" {
  name                = "${var.name_prefix}-agw"
  resource_group_name = var.resource_group_name
  location            = var.location

  sku {
    name     = "WAF_v2"
    tier     = "WAF_v2"
    capacity = 1
  }

  gateway_ip_configuration {
    name      = "appgw-ipconfig"
    subnet_id = var.agw_subnet_id
  }

  frontend_port {
    name = "http-port"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = var.public_ip_id
  }

  backend_address_pool {
    name  = "frontend-pool"
    fqdns = [var.frontend_fqdn]
  }

  backend_address_pool {
    name  = "backend-pool"
    fqdns = [var.backend_fqdn]
  }

  backend_http_settings {
    name                           = "http-settings"
    cookie_based_affinity          = "Disabled"
    port                           = 80
    protocol                       = "Http"
    request_timeout                = 30
    pick_host_name_from_backend_address = true
  }

  http_listener {
    name                           = "frontend-listener"
    frontend_ip_configuration_name = "frontend-ip"
    frontend_port_name             = "http-port"
    protocol                       = "Http"
  }

  url_path_map {
    name                               = "frontend-pathmap"
    default_backend_address_pool_name  = "frontend-pool"
    default_backend_http_settings_name = "http-settings"

    path_rule {
      name                       = "api-path"
      paths                      = ["/api/*"]
      backend_address_pool_name  = "backend-pool"
      backend_http_settings_name = "http-settings"
    }
  }

  request_routing_rule {
    name               = "frontend-rule"
    rule_type          = "PathBasedRouting"
    http_listener_name = "frontend-listener"
    url_path_map_name  = "frontend-pathmap"

    # NEW: required by API 2021-08-01+
    priority = 100
  }

  waf_configuration {
    enabled          = true
    firewall_mode    = "Detection"
    rule_set_type    = "OWASP"
    rule_set_version = "3.2"
  }

  tags = var.tags
}
