output "identity_id" {
  value = azurerm_user_assigned_identity.uami.id
}

output "identity_principal_id" {
  value = azurerm_user_assigned_identity.uami.principal_id
}

output "identity_client_id" {
  value = azurerm_user_assigned_identity.uami.client_id
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.law.id
}

output "container_app_environment_id" {
  value = azurerm_container_app_environment.container_app_env.id
}


