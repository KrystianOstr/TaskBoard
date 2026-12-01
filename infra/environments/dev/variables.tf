variable "resource_group_name" {
  type        = string
  description = "The name of the resource group where the user-assigned managed identity will be deployed."
}

variable "identity_name" {
  type        = string
  description = "The name of the user-assigned managed identity."
}

variable "tags" {
  type        = map(string)
  description = "A map of key-value pairs used to tag the managed identity for organization and management."
}

variable "acr_name" {
  type        = string
  description = "The name of the existing Azure Container Registry."
}

variable "acr_resource_group_name" {
  type        = string
  description = "The name of the resource group containing the existing Azure Container Registry."
}