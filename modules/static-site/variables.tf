variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
}

variable "storage_account_name" {
  description = "Globally unique Azure Storage account name."
  type        = string
}

variable "location" {
  description = "Azure region for the website resources."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "The environment must be either dev or prod."
  }
}

variable "website_source_path" {
  description = "Local path containing the website files."
  type        = string
}
