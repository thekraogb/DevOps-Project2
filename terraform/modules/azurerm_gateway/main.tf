resource "azurerm_public_ip" "appgw_pip" {
  name                = "${var.name}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_application_gateway" "agw" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name

  sku {
    name     = var.sku_name # Standard_v2
    tier     = var.sku_tier # Standard_v2
    capacity = var.capacity
  }

  gateway_ip_configuration {
    name      = "gw-ip-config"
    subnet_id = var.subnet_id
  }

  frontend_port {
    name = "http-port"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "agw-frontend-ip"
    public_ip_address_id = azurerm_public_ip.appgw_pip.id
  }


  probe {
    name                                   = "frontend-probe"
    protocol                               = "Https"
    port = 443
    path                                   = "/"
    host             = var.frontend_fqdn
    interval                               = 30
    timeout                                = 30
    unhealthy_threshold                    = 3
    pick_host_name_from_backend_http_settings = false
  }

  probe {
    name                                   = "backend-probe"
    protocol                               = "Https"
    port = 443
    path                                   = "/api/health"
    host             = var.backend_fqdn
    interval                               = 30
    timeout                                = 30
    unhealthy_threshold                    = 3
    pick_host_name_from_backend_http_settings = false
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
    name                  = "frontend-http"
    port                  = 443
    protocol              = "Https"
    cookie_based_affinity = "Disabled"
    path = "/"
    request_timeout       = 30
    host_name             = var.frontend_fqdn
    probe_name            = "frontend-probe"
  }

 
  backend_http_settings {
    name                  = "backend-http"
    port                  = 443
    protocol              = "Https"
    cookie_based_affinity = "Disabled"
    path = "/api/"
    request_timeout       = 30
    host_name             = var.backend_fqdn
    probe_name            = "backend-probe"
  }

  http_listener {
    name                           = "appgw-listener"
    frontend_ip_configuration_name = "agw-frontend-ip" 
    frontend_port_name             = "http-port"
    protocol                       = "Http"
  }

  url_path_map {
    name                               = "path-based-routing"
    default_backend_address_pool_name  = "frontend-pool"
    default_backend_http_settings_name = "frontend-http"

    path_rule {
      name                       = "api-rule"
      paths                      = ["/api/*"]
      backend_address_pool_name  = "backend-pool"
      backend_http_settings_name = "backend-http" 
    }

    path_rule {
      name                       = "frontend-rule"
      paths                      = ["/*"]
      backend_address_pool_name  = "frontend-pool"
      backend_http_settings_name = "frontend-http" 
    }
  }

  request_routing_rule {
    name               = "main-routing-rule"
    rule_type          = "PathBasedRouting"
    http_listener_name = "appgw-listener"
    url_path_map_name  = "path-based-routing"
    backend_address_pool_name = "frontend-pool"
    backend_http_settings_name = "frontend-http"
    priority           = 100
  }


  tags = var.tags
}
