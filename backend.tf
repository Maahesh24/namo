terraform {
  # Uncomment and configure this Azure backend when you have a storage account,
  # blob container, and resource group ready for remote state management.
  # backend "azurerm" {
  #   resource_group_name  = "tfstate-rg"
  #   storage_account_name = "tfstateacct001"
  #   container_name       = "tfstate"
  #   key                  = "dev.terraform.tfstate"
  # }
}
