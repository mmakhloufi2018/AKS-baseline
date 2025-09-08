terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 2.99.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.3.1"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_resource_group" "aks" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_log_analytics_workspace" "aks" {
  name                = "la-aks-${random_string.suffix.result}"
  location            = var.location
  resource_group_name = azurerm_resource_group.aks.name
  sku                 = var.log_analytics_sku
  retention_in_days   = var.log_analytics_retention_days
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-${random_string.suffix.result}"
  location            = var.location
  resource_group_name = azurerm_resource_group.aks.name
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.kubernetes_version

  default_node_pool {
    name            = "system"
    vm_size         = var.default_node_pool_vm_size
    node_count      = var.default_node_pool_node_count
    vnet_subnet_id  = var.nodepools_subnet_id
    os_disk_size_gb = var.default_node_pool_os_disk_size_gb
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin    = var.network_plugin
    network_policy    = var.network_policy
    load_balancer_sku = var.load_balancer_sku
  }

  role_based_access_control {
    enabled = var.rbac_enabled
  }

  oms_agent {
    log_analytics_workspace_id = azurerm_log_analytics_workspace.aks.id
  }

  tags = var.tags
}

resource "azurerm_kubernetes_cluster_node_pool" "user" {
  name                  = "npuser01"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id
  vm_size               = var.user_node_pool_vm_size
  node_count            = var.user_node_pool_node_count
  vnet_subnet_id        = var.nodepools_subnet_id
  mode                  = "User"
}

output "aks_cluster_name" {
  value = azurerm_kubernetes_cluster.aks.name
}
