resource "azurerm_user_assigned_identity" "uami" {
  resource_group_name = data.azurerm_resource_group.rg_dev.name
  location            = data.azurerm_resource_group.rg_dev.location
  name                = var.identity_name

  tags = var.tags
}