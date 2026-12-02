data "azurerm_resource_group" "rg_dev" {
  name = var.resource_group_name
}

data "azurerm_container_registry" "acr" {
  resource_group_name = var.acr_resource_group_name
  name                = var.acr_name
}