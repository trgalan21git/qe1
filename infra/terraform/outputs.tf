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
  value = azapi_resource.test_workspace.output.properties.workspaceId
}

output "test_workspace_url" {
  value = "https://${azapi_resource.test_workspace.output.properties.workspaceUrl}"
}

output "test_compute_mode" {
  value = azapi_resource.test_workspace.output.properties.computeMode
}

output "sp_test_client_id" {
  value = azuread_application.test.client_id
}

output "sp_prod_client_id" {
  value = azuread_application.prod.client_id
}
