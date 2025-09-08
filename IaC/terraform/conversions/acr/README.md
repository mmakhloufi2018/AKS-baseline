# ACR Conversion

This example shows how to deploy the Azure Container Registry stack entirely with Terraform. It mirrors the Bicep module provided in the repository but allows working with Terraform only.

## Usage

```bash
terraform init -backend=false
terraform apply -var="resource_group_name=rg-example" \
    -var="location=eastus2" \
    -var="vnet_id=/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-network/providers/Microsoft.Network/virtualNetworks/vnet-aks" \
    -var="nodepools_subnet_id=/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-network/providers/Microsoft.Network/virtualNetworks/vnet-aks/subnets/snet-clusternodes" \
    -var="acr_sku=Premium" \
    -var="acr_retention_days=30"
```

## Notes
- The configuration uses provider `azurerm` version `~> 2.99.0` and `random` version `~> 3.3.1`.
- Networking resources referenced by `vnet_id` and `nodepools_subnet_id` must already exist.
- Additional variables allow customizing the registry SKU, network rules, data endpoint, and log analytics retention.
