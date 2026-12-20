resource "azurerm_resource_group" "this" {
  name     = "rg-${var.prefix}"
  location = var.location
  tags     = var.tags
}
module "monitoring" {
  source              = "./modules/monitoring"
  prefix              = var.prefix
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  tags                = var.tags
}
module "network" {
  source              = "./modules/network"
  prefix              = var.prefix
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  vnet_cidr           = var.vnet_cidr
  tags                = var.tags
}
module "aks" {
  source                     = "./modules/aks"
  prefix                     = var.prefix
  resource_group_name        = azurerm_resource_group.this.name
  location                   = var.location
  subnet_id                  = module.network.aks_subnet_id
  log_analytics_workspace_id = module.monitoring.workspace_id
  node_count                 = var.aks_node_count
  vm_size                    = var.aks_vm_size
  tags                       = var.tags
}
module "keyvault" {
  source              = "./modules/keyvault"
  prefix              = var.prefix
  resource_group_name = azurerm_resource_group.this.name
  location            = var.location
  tags                = var.tags
}
