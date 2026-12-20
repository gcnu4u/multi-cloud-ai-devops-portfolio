variable "prefix" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "subnet_id" { type = string }
variable "log_analytics_workspace_id" { type = string }
variable "node_count" { type = number }
variable "vm_size" { type = string }
variable "tags" { type = map(string) }
resource "azurerm_kubernetes_cluster" "this" {
  name                = "aks-${var.prefix}"
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.prefix
  tags                = var.tags
  default_node_pool {
    name           = "system"
    node_count     = var.node_count
    vm_size        = var.vm_size
    vnet_subnet_id = var.subnet_id
    zones          = ["1", "2"]
  }
  identity { type = "SystemAssigned" }
  network_profile {
    network_plugin = "azure"
    network_policy = "azure"
  }
  oms_agent {
    log_analytics_workspace_id = var.log_analytics_workspace_id
  }
  azure_active_directory_role_based_access_control {
    azure_rbac_enabled = true
  }
}
output "cluster_name" { value = azurerm_kubernetes_cluster.this.name }
output "kubelet_identity_object_id" {
  value = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}
