resource "azurerm_container_app" "container_app" {
  name                         = var.container_app_name
  container_app_environment_id = azurerm_container_app_environment.container_app_env.id
  resource_group_name          = data.azurerm_resource_group.rg_dev.name
  revision_mode                = "Single"

  depends_on = [azurerm_role_assignment.acr_pull]

  template {
    container {
      name   = var.container_name
      image  = var.container_image
      cpu    = 0.25
      memory = "0.5Gi"

      liveness_probe {
        port      = 8080
        transport = "HTTP"
        path      = "/health/live"
      }
      startup_probe {
        port      = 8080
        transport = "HTTP"
        path      = "/health/startup"
      }
      readiness_probe {
        port      = 8080
        transport = "HTTP"
        path      = "/health/ready"
      }
    }

    http_scale_rule {
      name                = "http-scaling"
      concurrent_requests = "10"
    }

    min_replicas = 0
    max_replicas = 3
  }


  ingress {
    external_enabled           = true
    target_port                = 8080
    allow_insecure_connections = false
    transport                  = "auto"

    traffic_weight {
      percentage      = 100
      latest_revision = true
    }
  }
  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.uami.id]
  }
  registry {
    server   = data.azurerm_container_registry.acr.login_server
    identity = azurerm_user_assigned_identity.uami.id
  }

  tags = var.tags
}