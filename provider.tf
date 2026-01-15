terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-tf-backend-prod-72"
    storage_account_name = "tfsbackend72"
    container_name       = "tfstate72"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
