output "development_resource_group" {
  description = "Development resource group name."
  value       = module.static_site.resource_group_name
}

output "development_storage_account" {
  description = "Development Storage account name."
  value       = module.static_site.storage_account_name
}

output "development_website_url" {
  description = "Development website HTTPS endpoint."
  value       = module.static_site.website_url
}
