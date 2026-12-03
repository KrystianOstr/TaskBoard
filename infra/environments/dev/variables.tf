variable "resource_group_name" {
  type        = string
  description = "The name of the resource group where Azure resources will be deployed."
}

variable "identity_name" {
  type        = string
  description = "The name of the user-assigned managed identity."
}

variable "tags" {
  type        = map(string)
  description = "A map of key-value pairs used to tag Azure resources for organization and management."
}

variable "acr_name" {
  type        = string
  description = "The name of the existing Azure Container Registry."
}

variable "acr_resource_group_name" {
  type        = string
  description = "The name of the resource group containing the existing Azure Container Registry."
}

variable "log_analytics_workspace_name" {
  type        = string
  description = "The name of the Log Analytics Workspace used to collect and analyze application and infrastructure logs."
}

variable "log_analytics_workspace_sku" {
  type        = string
  description = "The SKU of the Log Analytics Workspace, which determines its pricing tier."
}

variable "container_app_environment_name" {
  type        = string
  description = "The name of the Azure Container Apps Environment where container applications will be deployed."
}

variable "monitor_diagnostic_setting_name" {
  type        = string
  description = "The name of the Azure Monitor Diagnostic Setting used to collect and route resource logs and metrics."
}

variable "container_app_name" {
  type        = string
  description = "The name of the Azure Container App to be deployed."
}

variable "container_name" {
  type        = string
  description = "The name of the container running within the Azure Container App."
}

variable "container_image" {
  type        = string
  description = "The container image to be deployed, including the registry hostname, repository name, and image tag or digest."
}