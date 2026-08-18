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
  value       = azurerm_virtual_network.main.name
}

output "app_subnet_id" {
  description = "Resource ID of the application subnet"
  value       = azurerm_subnet.app.id
}

output "private_subnet_id" {
  description = "Resource ID of the private subnet"
  value       = azurerm_subnet.private.id
}

output "app_nsg_id" {
  description = "Resource ID of the application Network Security Group"
  value       = azurerm_network_security_group.app.id
}