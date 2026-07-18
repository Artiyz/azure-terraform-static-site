output "production_resource_group" {
  description = "Production resource group name."
  value       = module.static_site.resource_group_name
}

output "production_storage_account" {
  description = "Production Storage account name."
  value       = module.static_site.storage_account_name
}

output "production_website_url" {
  description = "Production website HTTPS endpoint."
  value       = module.static_site.website_url
}
