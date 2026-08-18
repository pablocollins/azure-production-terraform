output "resource_group_name" {
  description = "Name of the Azure Resource Group"
  value       = azurerm_resource_group.main.name
}

output "resource_group_location" {
  description = "Azure region of the Resource Group"
  value       = azurerm_resource_group.main.location
}

output "virtual_network_name" {
  description = "Name of the Azure Virtual Network"
  value       = module.networking.virtual_network_name
}

output "app_subnet_id" {
  description = "Resource ID of the application subnet"
  value       = module.networking.app_subnet_id
}

output "private_subnet_id" {
  description = "Resource ID of the private subnet"
  value       = module.networking.private_subnet_id
}

output "app_nsg_id" {
  description = "Resource ID of the application Network Security Group"
  value       = module.networking.app_nsg_id
}

output "managed_identity_id" {
  description = "Resource ID of the managed identity"
  value       = module.security.managed_identity_id
}

output "key_vault_name" {
  description = "Name of the Azure Key Vault"
  value       = module.security.key_vault_name
}

output "app_service_plan_id" {
  description = "Resource ID of the App Service Plan."
  value       = module.app.app_service_plan_id
}

output "web_app_id" {
  description = "Resource ID of the Linux Web App."
  value       = module.app.web_app_id
}

output "web_app_name" {
  description = "Name of the Linux Web App."
  value       = module.app.web_app_name
}

output "web_app_default_hostname" {
  description = "Default hostname of the Linux Web App."
  value       = module.app.web_app_default_hostname
}

output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics Workspace."
  value       = module.monitoring.log_analytics_workspace_id
}

output "application_insights_id" {
  description = "Resource ID of Application Insights."
  value       = module.monitoring.application_insights_id
}