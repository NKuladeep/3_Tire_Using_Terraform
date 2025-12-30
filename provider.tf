#Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
  client_id       = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  client_secret   = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  tenant_id       = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  subscription_id = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
}

terraform {
  backend "azurerm" {
    access_key           = "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"  # Can also be set via `ARM_ACCESS_KEY` environment variable.
    storage_account_name = "xxxxxxx"                   # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "xxxxxxx"                   # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "xxxxxxx"                   # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
}
