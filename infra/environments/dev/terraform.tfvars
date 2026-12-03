resource_group_name = "rg-taskboard-dev"
identity_name       = "id-taskboard-dev"

acr_resource_group_name = "rg-taskboard-shared"
acr_name                = "containerregistrytaskboard2863"

log_analytics_workspace_name = "law-taskboard-dev"
log_analytics_workspace_sku  = "PerGB2018"

container_app_environment_name = "cae-taskboard-dev"
container_app_name             = "ca-taskboard-dev"
container_name                 = "taskboard"
container_image                = "containerregistrytaskboard2863.azurecr.io/taskboard:58"

monitor_diagnostic_setting_name = "diag-taskboard-dev"

tags = {
  "project"     = "taskboard"
  "environment" = "dev"
  "managed_by"  = "terraform"
}