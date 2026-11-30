resource_group_name = "rg-taskboard-shared"
acr_name            = "containerregistrytaskboard2863"
acr_sku             = "Basic"
tags = {
  "project"     = "taskboard",
  "environment" = "shared",
  "managed_by"  = "terraform"
}