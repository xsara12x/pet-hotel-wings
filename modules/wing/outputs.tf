output "website_url" {
  value = azurerm_storage_account.wing_storage.primary_web_endpoint
}

output "guest_count" {
  value = length(var.guests)
}
