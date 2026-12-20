# Azure Landing Zone (Terraform)

Modular reference landing zone: resource group, hub-style VNet with AKS/app subnets, AKS (managed identity, Azure CNI, Log Analytics agent), Key Vault (RBAC, purge protection), and Log Analytics workspace.

## Layout
- `main.tf` wires modules; `variables.tf` / `outputs.tf` define the contract.
- `modules/network`, `modules/aks`, `modules/keyvault`, `modules/monitoring`.

## Usage
```bash
cp terraform.tfvars.example terraform.tfvars  # edit names/region
terraform init
terraform plan
terraform apply   # review cost first; AKS nodes bill hourly
```
State: use a remote `azurerm` backend in real environments (see commented block in `providers.tf`).
