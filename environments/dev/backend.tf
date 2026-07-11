terraform {
  backend "azurerm" {
    resource_group_name  = "rg-cst8922-tfstate"
    storage_account_name = "stcst8922tf94960f"
    container_name       = "tfstate"
    key                  = "development.terraform.tfstate"
  }
}
