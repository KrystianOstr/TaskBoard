resource "azurerm_role_assignment" "acr_pull" {
  principal_id         = azurerm_user_assigned_identity.uami.principal_id
  scope                = data.azurerm_container_registry.acr.id
  role_definition_name = "Container Registry Repository Reader"
  principal_type       = "ServicePrincipal"
}