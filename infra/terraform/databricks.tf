# Item 2: attach the prod workspace to the existing metastore
resource "databricks_metastore_assignment" "prod" {
  provider     = databricks.account
  workspace_id = azapi_resource.prod_workspace.output.properties.workspaceId
  metastore_id = var.metastore_id
}

# Item 9: add both service principals to the Databricks account
resource "databricks_service_principal" "test" {
  provider       = databricks.account
  application_id = azuread_service_principal.test.client_id
  display_name   = "sp-qe1-test"
}

resource "databricks_service_principal" "prod" {
  provider       = databricks.account
  application_id = azuread_service_principal.prod.client_id
  display_name   = "sp-qe1-prod"
}

# Item 9: test principal to the test workspace only
resource "databricks_mws_permission_assignment" "test" {
  provider     = databricks.account
  workspace_id = data.azurerm_databricks_workspace.test.workspace_id
  principal_id = databricks_service_principal.test.id
  permissions  = ["USER"]
}

# Item 9: prod principal to the prod workspace only
resource "databricks_mws_permission_assignment" "prod" {
  provider     = databricks.account
  workspace_id = azapi_resource.prod_workspace.output.properties.workspaceId
  principal_id = databricks_service_principal.prod.id
  permissions  = ["USER"]

  depends_on = [databricks_metastore_assignment.prod]
}
