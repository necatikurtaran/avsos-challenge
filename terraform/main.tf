terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

# azurerm 4.x plan/apply için abonelik kimliği ister:
# ARM_SUBSCRIPTION_ID ortam değişkeniyle verilir.
provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "demo" {
  name     = "rg-web-demo"
  location = "swedencentral"
}

# Storage account adı tüm Azure'da benzersiz olmalıdır.
resource "random_string" "suffix" {
  length  = 8
  upper   = false
  special = false
}

resource "azurerm_storage_account" "demo" {
  name                     = "stwebdemo${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.demo.name
  location                 = azurerm_resource_group.demo.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  # Ağ üzerinden genel erişim ve anonim blob erişimi kapalı.
  public_network_access_enabled   = false
  allow_nested_items_to_be_public = false

  https_traffic_only_enabled = true
  min_tls_version            = "TLS1_2"
}

output "storage_account_name" {
  value = azurerm_storage_account.demo.name
}
