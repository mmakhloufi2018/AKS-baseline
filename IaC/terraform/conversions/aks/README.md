# AKS Conversion

This example provisions an Azure Kubernetes Service cluster and its supporting resources using Terraform only.
It roughly mirrors the Bicep setup found in this repository but is simplified for demonstration.

## Usage

```bash
terraform init -backend=false
terraform apply -var="resource_group_name=rg-example" \
    -var="location=eastus2" \
    -var="nodepools_subnet_id=/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-network/providers/Microsoft.Network/virtualNetworks/vnet-aks/subnets/snet-clusternodes" \
    -var="default_node_pool_vm_size=Standard_DS2_v2" \
    -var="user_node_pool_node_count=2"
```

## Notes
- The configuration uses provider `azurerm` version `~> 2.99.0` and `random` version `~> 3.3.1`.
- The specified subnet must already exist and be delegated for AKS node pools.
- Extra variables expose Kubernetes version, node pool sizing, network plugins, and tags for parity with the Bicep example.
