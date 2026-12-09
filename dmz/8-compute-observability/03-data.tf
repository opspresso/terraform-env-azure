data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "identity" {
  name = "rg-forge-desktop-dmz"
}

data "azurerm_resource_group" "source" {
  for_each = {
    forge  = "rg-forge-desktop-dmz-hosts"
    runway = "rg-agent-runway-dmz-apps"
  }
  name = each.value
}
