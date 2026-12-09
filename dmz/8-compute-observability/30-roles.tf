resource "azurerm_role_definition" "source" {
  for_each = data.azurerm_resource_group.source
  name     = "AgentOps ${each.key} compute observability (dmz)"
  scope    = each.value.id

  permissions {
    actions = concat([
      "Microsoft.Insights/metricDefinitions/read",
      "Microsoft.Insights/metrics/read",
      ], each.key == "forge" ? [
      "Microsoft.Compute/virtualMachines/read",
      "Microsoft.Compute/virtualMachines/retrieveBootDiagnosticsData/action",
      ] : [
      "Microsoft.Compute/virtualMachineScaleSets/read",
      "Microsoft.Compute/virtualMachineScaleSets/virtualMachines/read",
      "Microsoft.Compute/virtualMachineScaleSets/virtualMachines/retrieveBootDiagnosticsData/action",
    ])
  }
  assignable_scopes = [each.value.id]
}

resource "azurerm_role_assignment" "source" {
  for_each           = data.azurerm_resource_group.source
  scope              = each.value.id
  role_definition_id = azurerm_role_definition.source[each.key].role_definition_resource_id
  principal_id       = azurerm_user_assigned_identity.collector.principal_id
  principal_type     = "ServicePrincipal"
}
