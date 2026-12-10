output "resource_group_name" {
  description = "Name of the resource group."
  value       = azurerm_resource_group.main.name
}

output "virtual_network_ids" {
  description = "Virtual network names mapped to their resource IDs."

  value = {
    for key, network in azurerm_virtual_network.vnet :
    key => network.id
  }
}