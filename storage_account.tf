resource "azurerm_storage_account" "stg-account" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
   allow_nested_items_to_be_public    = true 

  tags = {
    environment = "staging"
  }
}

resource "azurerm_storage_container" "data" {
  name                  = "data"
  storage_account_name   = var.storage_account_name
  container_access_type = "private"
  depends_on = [
     azurerm_storage_account.stg-account
   ]
}


resource "azurerm_storage_blob" "sample" {
  name                   = "sample.txt"
  storage_account_name   = var.storage_account_name
  storage_container_name = "data"
  type                   = "Block"
  source                 = "sample.txt"
  depends_on = [ 
    azurerm_storage_container.data 
    ]
}



