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

variable "kubernetes_version" {
  description = "Kubernetes version for the cluster"
  type        = string
  default     = "1.27.7"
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

variable "default_node_pool_vm_size" {
  description = "VM size for the system node pool"
  type        = string
  default     = "Standard_DS2_v2"
}

variable "default_node_pool_node_count" {
  description = "Number of nodes in the system node pool"
  type        = number
  default     = 1
}

variable "default_node_pool_os_disk_size_gb" {
  description = "OS disk size for system node pool nodes"
  type        = number
  default     = 120
}

variable "user_node_pool_vm_size" {
  description = "VM size for the user node pool"
  type        = string
  default     = "Standard_DS3_v2"
}

variable "user_node_pool_node_count" {
  description = "Number of nodes in the user node pool"
  type        = number
  default     = 2
}

variable "network_plugin" {
  description = "Network plugin for the cluster"
  type        = string
  default     = "azure"
}

variable "network_policy" {
  description = "Network policy for the cluster"
  type        = string
  default     = "azure"
}

variable "load_balancer_sku" {
  description = "Load balancer SKU"
  type        = string
  default     = "standard"
}

variable "rbac_enabled" {
  description = "Enable Kubernetes RBAC"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to the cluster"
  type        = map(string)
  default = {
    env = "demo"
  }
}
