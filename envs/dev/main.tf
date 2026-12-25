terraform {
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

provider "azurerm" {
  features {}
}

module "wing" {
  source = "../../modules/wing"

  env              = "dev"
  owner            = "sara"
  location         = "uaenorth"
  wing_name        = "flying-butterfly"
  guests           = ["Test1", "Test2", "Test3"]
  replication_type = "LRS"
  check_in_time    = "15:00"
}

output "website_url" {
  value = module.wing.website_url
}

output "guest_count" {
  value = module.wing.guest_count
}
