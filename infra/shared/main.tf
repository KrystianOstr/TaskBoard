resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = data.azurerm_resource_group.rg_shared.name
  location            = data.azurerm_resource_group.rg_shared.location
  sku                 = var.acr_sku
  admin_enabled       = false

  role_assignment_mode          = "AbacRepositoryPermissions"
  public_network_access_enabled = true


  tags = var.tags
}
