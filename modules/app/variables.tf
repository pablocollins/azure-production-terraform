variable "resource_group_name" {
  description = "Name of the resource group where the App Service resources will be created."
  type        = string
}

variable "location" {
  description = "Azure region for the App Service resources."
  type        = string
}

variable "app_service_plan_name" {
  description = "Name of the App Service Plan."
  type        = string
}

variable "web_app_name" {
  description = "Name of the Linux Web App."
  type        = string
}

variable "managed_identity_id" {
  description = "Resource ID of the user-assigned managed identity attached to the Web App."
  type        = string
}

variable "service_plan_sku_name" {
  description = "SKU used by the App Service Plan."
  type        = string
  default     = "B1"
}

variable "tags" {
  description = "Tags applied to App Service resources."
  type        = map(string)
  default     = {}
}