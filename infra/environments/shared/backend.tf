terraform {
  backend "azurerm" {
    resource_group_name  = "rg_tf_state_for_everything"
    storage_account_name = "satfstate785436"
    container_name       = "taskboard"
    key                  = "shared.tfstate"
    use_azuread_auth     = true
  }
}