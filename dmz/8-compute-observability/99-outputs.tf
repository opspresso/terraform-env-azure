output "azure_compute" {
  value = {
    tenant_id       = data.azurerm_client_config.current.tenant_id
    subscription_id = var.subscription_id
    client_id       = azurerm_user_assigned_identity.collector.client_id
    forge_group     = data.azurerm_resource_group.source["forge"].name
    runway_group    = data.azurerm_resource_group.source["runway"].name
  }
}
