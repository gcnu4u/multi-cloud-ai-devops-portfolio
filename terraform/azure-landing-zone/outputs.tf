output "resource_group" { value = azurerm_resource_group.this.name }
output "aks_cluster_name" { value = module.aks.cluster_name }
output "key_vault_uri" { value = module.keyvault.vault_uri }
output "log_analytics_workspace_id" { value = module.monitoring.workspace_id }
