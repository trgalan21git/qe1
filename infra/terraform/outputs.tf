output "prod_workspace_id" {
  value = azapi_resource.prod_workspace.output.properties.workspaceId
}

output "prod_workspace_url" {
  value = "https://${azapi_resource.prod_workspace.output.properties.workspaceUrl}"
}

output "prod_compute_mode" {
  value = azapi_resource.prod_workspace.output.properties.computeMode
}

output "test_workspace_id" {
  value = data.azurerm_databricks_workspace.test.workspace_id
}

output "test_workspace_url" {
  value = "https://${data.azurerm_databricks_workspace.test.workspace_url}"
}

output "sp_test_client_id" {
  value = azuread_application.test.client_id
}

output "sp_prod_client_id" {
  value = azuread_application.prod.client_id
}
