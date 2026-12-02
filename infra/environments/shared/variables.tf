variable "resource_group_name" {
  type        = string
  description = "The name of the resource group where the Azure Container Registry will be deployed."
}

variable "acr_name" {
  type        = string
  description = "The globally unique name of the Azure Container Registry."
}

variable "acr_sku" {
  type        = string
  description = "The SKU of the Azure Container Registry. Possible values are Basic, Standard, and Premium."
}

variable "tags" {
  type        = map(string)
  description = "A map of key-value pairs used to tag Azure resources for organization and management."
}