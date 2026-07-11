output "resource_group_name" {
  description = "Website resource group name."
  value       = azurerm_resource_group.site.name
}

output "storage_account_name" {
  description = "Website storage account name."
  value       = azurerm_storage_account.site.name
}

output "website_url" {
  description = "Public HTTPS endpoint for the static website."
  value       = azurerm_storage_account.site.primary_web_endpoint
}
