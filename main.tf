terraform {
  required_version = ">= 1.8"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.71"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "local" {
  }
}

provider "azurerm" {
  subscription_id     = "389e5bc4-18da-447e-bc9b-ca456a5840f2"
  tenant_id           = "bc3c1d1a-b9b6-4fa8-ad1b-377931b7e4fa"

  features {}
}

locals {
}


resource "azurerm_resource_group" "c2c_webapp_rg" {
  name     = "c2c_webapp_rg"
  location = "West Europe"
}

resource "azurerm_service_plan" "c2c_webapp_sp" {
  name                = "c2c_webapp_sp"
  resource_group_name = azurerm_resource_group.c2c_webapp_rg.name
  location            = azurerm_resource_group.c2c_webapp_rg.location
  os_type             = "Linux"
  sku_name            = "B1"
}


resource "azurerm_linux_web_app" "c2c_webapp_as" {
  name                = "c2c-webapp"
  resource_group_name = azurerm_resource_group.c2c_webapp_rg.name
  location            = azurerm_service_plan.c2c_webapp_sp.location
  service_plan_id     = azurerm_service_plan.c2c_webapp_sp.id

  site_config {
    application_stack {
      node_version = "24-lts"
    }
  }
}