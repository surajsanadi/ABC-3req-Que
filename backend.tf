terraform {
  backend "azurerm" {
    resource_group_name  = "suraj-RG"
    storage_account_name = "surajadosa"
    container_name       = "terraformado"
    key                  = "Evalex.tfstate"
  }
}