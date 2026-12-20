variable "prefix" {
  type        = string
  description = "Name prefix, e.g. contoso-dev"
  default     = "portfolio-dev"
}
variable "location" {
  type    = string
  default = "eastus2"
}
variable "vnet_cidr" {
  type    = string
  default = "10.40.0.0/16"
}
variable "aks_node_count" {
  type    = number
  default = 2
}
variable "aks_vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}
variable "tags" {
  type = map(string)
  default = {
    environment = "dev"
    owner       = "platform"
    managed_by  = "terraform"
  }
}
