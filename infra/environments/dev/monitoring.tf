resource "azurerm_log_analytics_workspace" "law" {
  name                = var.log_analytics_workspace_name
  location            = data.azurerm_resource_group.rg_dev.location
  resource_group_name = data.azurerm_resource_group.rg_dev.name
  sku                 = var.log_analytics_workspace_sku
  retention_in_days   = 30

  tags = var.tags
}


resource "azurerm_monitor_diagnostic_setting" "monitor_diagnostic_setting" {
  name                           = var.monitor_diagnostic_setting_name
  target_resource_id             = azurerm_container_app_environment.container_app_env.id
  log_analytics_workspace_id     = azurerm_log_analytics_workspace.law.id
  log_analytics_destination_type = "Dedicated"

  enabled_log {
    category = "ContainerAppConsoleLogs"
  }

  enabled_log {
    category = "ContainerAppSystemLogs"
  }
}