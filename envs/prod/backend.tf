terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "tfstate2667015228"
    container_name       = "tfstate"
    key                  = "wing-prod.tfstate"
  }
}
