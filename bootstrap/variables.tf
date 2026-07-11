variable "subscription_id" {
  description = "Azure subscription ID."
  type        = string
  sensitive   = true
}

variable "location" {
  description = "Azure region for remote-state resources."
  type        = string
  default     = "canadacentral"
}

variable "resource_group_name" {
  description = "Remote-state resource group name."
  type        = string
  default     = "rg-cst8922-tfstate"
}

variable "storage_account_name" {
  description = "Globally unique remote-state storage account name."
  type        = string
}
