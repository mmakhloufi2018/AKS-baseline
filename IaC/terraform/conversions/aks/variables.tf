variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-bu0001a0008"
}

variable "location" {
  description = "Region for AKS and supporting resources"
  type        = string
  default     = "eastus2"
}

variable "dns_prefix" {
  description = "DNS prefix for the cluster"
  type        = string
  default     = "aksdemo"
}

variable "nodepools_subnet_id" {
  description = "Subnet resource ID for AKS nodepools"
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-network/providers/Microsoft.Network/virtualNetworks/vnet-aks/subnets/snet-clusternodes"
}
