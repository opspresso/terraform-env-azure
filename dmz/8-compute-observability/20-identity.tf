resource "azurerm_user_assigned_identity" "collector" {
  name                = "agentops-compute-observability"
  resource_group_name = data.azurerm_resource_group.identity.name
  location            = data.azurerm_resource_group.identity.location
  tags = {
    Environment = "dmz"
    ManagedBy   = "Terraform"
    Project     = "terraform-env-azure/dmz/8-compute-observability"
  }
}

resource "azurerm_federated_identity_credential" "eks" {
  name                      = "eks-demo-azure-compute"
  user_assigned_identity_id = azurerm_user_assigned_identity.collector.id
  audience                  = ["api://AzureADTokenExchange"]
  issuer                    = var.oidc_issuer
  subject                   = "system:serviceaccount:addon-alloy:azure-compute"
}
