# Configure the Azure provider
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=3.103.1"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.18.0"
    }
  }

}

provider "azurerm" {
  features {}
}

# Create a new resource group if 'existing_rg' is false
resource "azurerm_resource_group" "resource_group" {
  name     = "${var.customer_prefix}-${var.environment}-rg"
  location = var.location
}

resource "azurerm_storage_account" "storage_acct" {
  name                     = "${var.customer_prefix}-${var.environment}-rg"
  resource_group_name      = azurerm_resource_group.resource_group.name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = split("_", var.storage_account_skus[var.environment])[1] # optional
  account_kind             = "StorageV2"

  tags = {
    environment = var.environment
  }
}