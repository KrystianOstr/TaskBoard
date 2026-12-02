resource_group_name = "rg-taskboard-dev"
identity_name       = "id-taskboard-dev"

acr_resource_group_name = "rg-taskboard-shared"
acr_name                = "containerregistrytaskboard2863"

tags = {
  "project"     = "taskboard"
  "environment" = "dev"
  "managed_by"  = "terraform"
}