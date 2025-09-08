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

variable "geo_redundancy_location" {
  description = "Secondary region used for geo-redundant services"
  type        = string
  default     = "centralus"
}

variable "vnet_id" {
  description = "Target virtual network resource ID"
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-network/providers/Microsoft.Network/virtualNetworks/vnet-aks"
}

variable "nodepools_subnet_id" {
  description = "Subnet resource ID for AKS nodepools"
  type        = string
  default     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-network/providers/Microsoft.Network/virtualNetworks/vnet-aks/subnets/snet-clusternodes"
}

variable "log_analytics_sku" {
  description = "SKU for the Log Analytics workspace"
  type        = string
  default     = "PerGB2018"
}

variable "log_analytics_retention_days" {
  description = "Retention in days for Log Analytics"
  type        = number
  default     = 30
}

variable "acr_sku" {
  description = "SKU of the container registry"
  type        = string
  default     = "Premium"
}

variable "acr_admin_enabled" {
  description = "Enable admin user on the registry"
  type        = bool
  default     = false
}

variable "acr_public_network_access_enabled" {
  description = "Allow public network access to the registry"
  type        = bool
  default     = false
}

variable "acr_network_default_action" {
  description = "Default action for the network rule set"
  type        = string
  default     = "Deny"
}

variable "acr_network_bypass_option" {
  description = "Bypass option for registry network rules"
  type        = string
  default     = "AzureServices"
}

variable "acr_retention_days" {
  description = "Number of days to retain untagged manifests"
  type        = number
  default     = 15
}

variable "acr_data_endpoint_enabled" {
  description = "Enable the dedicated data endpoint"
  type        = bool
  default     = true
}
