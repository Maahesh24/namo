output "resource_group_name" {
  description = "Azure resource group name."
  value       = module.azurerm_resource_group.name
}

output "resource_group_id" {
  description = "Azure resource group id."
  value       = module.azurerm_resource_group.id
}

output "virtual_network_name" {
  description = "Virtual network name."
  value       = module.azurerm_resource_vnet.name
}

output "key_vault_uri" {
  description = "Azure Key Vault URI."
  value       = module.azurerm_key_vault.vault_uri
}

output "vm_id" {
  description = "Linux VM resource id."
  value       = module.azurerm_linux_vm.id
}
