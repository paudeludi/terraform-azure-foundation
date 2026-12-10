output "resource_group_name" {
  description = "Name of the resource group."
  value       = azurerm_resource_group.main.name
}

output "virtual_network_names" {
  description = "Names of the created virtual networks."
  value       = azurerm_virtual_network.vnet[*].name
}

output "virtual_network_ids" {
  description = "Resource IDs of the virtual networks."
  value       = azurerm_virtual_network.vnet[*].id
}