variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
  sensitive   = true
}

variable "resource_group_name" {
  description = "Production resource group name."
  type        = string
}

variable "storage_account_name" {
  description = "Production Storage account name."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "canadacentral"
}
