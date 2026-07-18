module "static_site" {
  source = "../../modules/static-site"

  resource_group_name  = var.resource_group_name
  storage_account_name = var.storage_account_name
  location             = var.location
  environment          = "prod"
  website_source_path  = "${path.root}/../../website"
}
