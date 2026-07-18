locals {
  common_tags = {
    project     = "CST8922"
    environment = var.environment
    managed_by  = "Terraform"
    assignment  = "CST8922-Final-Project"
  }

  website_files = {
    "index.html" = {
      source       = "${var.website_source_path}/index.html"
      content_type = "text/html"
    }

    "404.html" = {
      source       = "${var.website_source_path}/404.html"
      content_type = "text/html"
    }

    "styles.css" = {
      source       = "${var.website_source_path}/styles.css"
      content_type = "text/css"
    }

    "script.js" = {
      source       = "${var.website_source_path}/script.js"
      content_type = "application/javascript"
    }

    "images/cloud-icon.svg" = {
      source       = "${var.website_source_path}/images/cloud-icon.svg"
      content_type = "image/svg+xml"
    }
  }
}

resource "azurerm_resource_group" "site" {
  name     = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_storage_account" "site" {
  name                            = var.storage_account_name
  resource_group_name             = azurerm_resource_group.site.name
  location                        = azurerm_resource_group.site.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  account_kind                    = "StorageV2"
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = true

  tags = local.common_tags
}

resource "azurerm_storage_account_static_website" "site" {
  storage_account_id = azurerm_storage_account.site.id
  index_document     = "index.html"
  error_404_document = "404.html"
}

resource "azurerm_storage_blob" "website_files" {
  for_each = local.website_files

  name                 = each.key
  storage_container_id = "${azurerm_storage_account.site.id}/blobServices/default/containers/$web"
  type                 = "Block"
  source               = each.value.source
  content_type         = each.value.content_type

  depends_on = [
    azurerm_storage_account_static_website.site
  ]
}
