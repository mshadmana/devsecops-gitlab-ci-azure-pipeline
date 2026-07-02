# Terraform Configuration - Azure
# Contains intentional security misconfigurations for Checkov demo

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "demo" {
  name     = "devsecops-demo-rg"
  location = "UK South"
}

# Vulnerability 1: Storage without HTTPS enforcement
resource "azurerm_storage_account" "vulnerable" {
  name                     = "devsecopsdemostorage"
  resource_group_name      = azurerm_resource_group.demo.name
  location                 = azurerm_resource_group.demo.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Checkov: CKV_AZURE_3 - Should be true
  enable_https_traffic_only = false
}

# Vulnerability 2: Storage container with public access
resource "azurerm_storage_container" "vulnerable" {
  name                  = "vulnerable-container"
  storage_account_name  = azurerm_storage_account.vulnerable.name
  # Checkov: CKV_AZURE_34 - Should be "private"
  container_access_type = "container"
}

# Vulnerability 3: NSG allowing all traffic
resource "azurerm_network_security_group" "vulnerable" {
  name                = "vulnerable-nsg"
  location            = azurerm_resource_group.demo.location
  resource_group_name = azurerm_resource_group.demo.name

  # Checkov: CKV_AZURE_77 - SSH from internet
  security_rule {
    name                       = "allow-all"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# Vulnerability 4: SQL Server publicly accessible
resource "azurerm_mssql_server" "vulnerable" {
  name                         = "devsecops-sql-server"
  resource_group_name          = azurerm_resource_group.demo.name
  location                     = azurerm_resource_group.demo.location
  version                      = "12.0"
  administrator_login          = "sqladmin"
  administrator_login_password = "Password123!"

  # Checkov: CKV_AZURE_52 - Should be false
  public_network_access_enabled = true
}
