resource "azurerm_container_app_environment" "env" {
  name                           = "${var.name_prefix}-env"
  location                       = var.location
  resource_group_name            = var.resource_group_name
  infrastructure_subnet_id       = var.infrastructure_subnet_id
  internal_load_balancer_enabled = false
}


resource "azurerm_container_app" "backend" {
  name                         = "${var.name_prefix}-backend"
  resource_group_name           = var.resource_group_name
  container_app_environment_id  = azurerm_container_app_environment.env.id
  revision_mode                 = "Single"

  template {
    container {
      name   = "backend"
      image  = var.backend_image
      cpu    = 0.5
      memory = "1Gi"

      dynamic "env" {
  for_each = merge(var.backend_env_vars, {
    APPINSIGHTS_INSTRUMENTATIONKEY = var.backend_ai_key
  })
  content {
    name  = env.key
    value = env.value
  }
}
    }
  }

  ingress {
    external_enabled = true
    target_port      = 8080
    transport        = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
}


resource "azurerm_container_app" "frontend" {
  depends_on = [azurerm_container_app.backend]

  name                         = "${var.name_prefix}-frontend"
  resource_group_name           = var.resource_group_name
  container_app_environment_id  = azurerm_container_app_environment.env.id
  revision_mode                 = "Single"

  template {
    container {
      name   = "frontend"
      image  = var.frontend_image
      cpu    = 0.5
      memory = "1Gi"

      dynamic "env" {
        for_each = merge(var.frontend_env_vars, {
          APPINSIGHTS_INSTRUMENTATIONKEY = var.frontend_ai_key
          VITE_API_BASE_URL = "https://${azurerm_container_app.backend.latest_revision_fqdn}"
        })
        content {
          name  = env.key
          value = env.value
        }
      }
    }
  }

  ingress {
    external_enabled = true
    target_port      = 80
    transport        = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
}
