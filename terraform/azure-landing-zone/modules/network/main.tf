variable "prefix" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "vnet_cidr" { type = string }
variable "tags" { type = map(string) }
resource "azurerm_virtual_network" "this" {
  name                = "vnet-${var.prefix}"
  address_space       = [var.vnet_cidr]
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}
resource "azurerm_subnet" "aks" {
  name                 = "snet-aks"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [cidrsubnet(var.vnet_cidr, 8, 1)]
}
resource "azurerm_subnet" "app" {
  name                 = "snet-app"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [cidrsubnet(var.vnet_cidr, 8, 2)]
}
output "aks_subnet_id" { value = azurerm_subnet.aks.id }
output "app_subnet_id" { value = azurerm_subnet.app.id }
output "vnet_id" { value = azurerm_virtual_network.this.id }
