variable "prefix" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "tags" { type = map(string) }
data "azurerm_client_config" "current" {}
resource "azurerm_key_vault" "this" {
  name                       = substr(replace("kv-${var.prefix}", "-", ""), 0, 24)
  location                   = var.location
  resource_group_name        = var.resource_group_name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  enable_rbac_authorization  = true
  purge_protection_enabled   = true
  soft_delete_retention_days = 30
  tags                       = var.tags
}
output "vault_uri" { value = azurerm_key_vault.this.vault_uri }
output "vault_id" { value = azurerm_key_vault.this.id }
