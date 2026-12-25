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

  env              = "prod"
  owner            = "sara"
  location         = "uaenorth"
  wing_name        = "flying-butterfly"
  guests           = ["Lucy", "Lulu", "Sharifa", "Khalfan", "Noor"]
  replication_type = "GRS"
  check_in_time    = "15:00"
}

output "website_url" {
  value = module.wing.website_url
}

output "guest_count" {
  value = module.wing.guest_count
}
