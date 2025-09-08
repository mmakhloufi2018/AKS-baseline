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

resource "azurerm_resource_group" "acr" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_log_analytics_workspace" "aks" {
  name                = "la-aks-${random_string.suffix.result}"
  location            = var.location
  resource_group_name = azurerm_resource_group.acr.name
  sku                 = var.log_analytics_sku
  retention_in_days   = var.log_analytics_retention_days
}

resource "azurerm_private_dns_zone" "acr" {
  name                = "privatelink.azurecr.io"
  resource_group_name = azurerm_resource_group.acr.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "acr" {
  name                  = "to-vnet"
  resource_group_name   = azurerm_resource_group.acr.name
  private_dns_zone_name = azurerm_private_dns_zone.acr.name
  virtual_network_id    = var.vnet_id
  registration_enabled  = false
}

resource "azurerm_container_registry" "acr" {
  name                          = "acr${random_string.suffix.result}"
  resource_group_name           = azurerm_resource_group.acr.name
  location                      = var.location
  sku                           = var.acr_sku
  admin_enabled                 = var.acr_admin_enabled
  public_network_access_enabled = var.acr_public_network_access_enabled
  data_endpoint_enabled         = var.acr_data_endpoint_enabled
  network_rule_set {
    default_action = var.acr_network_default_action
    ip_rule        = []
  }
  network_rule_bypass_option = var.acr_network_bypass_option
  retention_policy {
    days    = var.acr_retention_days
    enabled = true
  }
  georeplications {
    location = var.geo_redundancy_location
  }
  diagnostics {
    enabled      = true
    workspace_id = azurerm_log_analytics_workspace.aks.id
  }
}

resource "azurerm_private_endpoint" "acr" {
  name                = "acr-pe-${random_string.suffix.result}"
  location            = var.location
  resource_group_name = azurerm_resource_group.acr.name
  subnet_id           = var.nodepools_subnet_id

  private_service_connection {
    name                           = "acr-psc-${random_string.suffix.result}"
    private_connection_resource_id = azurerm_container_registry.acr.id
    is_manual_connection           = false
    subresource_names              = ["registry"]
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [azurerm_private_dns_zone.acr.id]
  }
}

output "container_registry_name" {
  value = azurerm_container_registry.acr.name
}
