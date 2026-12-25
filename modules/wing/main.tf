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

resource "random_string" "id" {
  length  = 6
  upper   = false
  special = false
}

locals {
  tags = {
    owner = var.owner
    env   = var.env
    wing  = var.wing_name
  }
  guests_text = join(", ", var.guests)
}

resource "azurerm_resource_group" "wing" {
  name     = "rg-${var.wing_name}-${var.env}-${random_string.id.result}"
  location = var.location
  tags     = local.tags
}

resource "azurerm_storage_account" "wing_storage" {
  name                     = "wing${var.env}${random_string.id.result}"
  resource_group_name      = azurerm_resource_group.wing.name
  location                 = azurerm_resource_group.wing.location
  account_tier             = "Standard"
  account_replication_type = var.replication_type
  tags                     = local.tags

  static_website {
    index_document = "index.html"
  }
}

resource "azurerm_storage_blob" "index" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.wing_storage.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"
  source_content         = <<-HTML
    <meta charset="utf-8">
    <h1>${upper(var.env)} - ${var.wing_name} Wing</h1>
    <p>Owner: ${var.owner}</p>
    <p>Guests (${length(var.guests)}): ${local.guests_text}</p>
    <p>Check-in: ${var.check_in_time}</p>
  HTML
}
