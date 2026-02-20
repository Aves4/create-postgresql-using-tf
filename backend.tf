terraform {
  backend "azurerm" {
    resource_group_name  = "likhitha-RG"
    storage_account_name = "likhistorage"
    container_name       = "a-cont"
    key                  = "postgresql"
  }
}
