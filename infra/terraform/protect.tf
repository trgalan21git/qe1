# Blocks deletion of the prod resource group and everything in it
resource "azurerm_management_lock" "prod" {
  name       = "lock-qe1-prod-nodelete"
  scope      = azurerm_resource_group.prod.id
  lock_level = "CanNotDelete"
  notes      = "Prod is managed by Terraform. Remove this lock only to retire prod."

  # Created after the workspace, and removed before it on a planned teardown
  depends_on = [azapi_resource.prod_workspace]
}
