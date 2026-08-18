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