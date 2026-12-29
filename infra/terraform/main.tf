# Test resource group
resource "azurerm_resource_group" "test" {
  name     = var.test_resource_group
  location = var.location
}

# Serverless test workspace (computeMode cannot be changed later)
resource "azapi_resource" "test_workspace" {
  type      = "Microsoft.Databricks/workspaces@2026-01-01"
  name      = var.test_workspace_name
  parent_id = azurerm_resource_group.test.id
  location  = azurerm_resource_group.test.location

  body = {
    sku = {
      name = "premium"
    }
    properties = {
      computeMode = "Serverless"
    }
  }

  response_export_values = [
    "properties.workspaceId",
    "properties.workspaceUrl",
    "properties.computeMode"
  ]
}

# Item 1
resource "azurerm_resource_group" "prod" {
  name     = var.prod_resource_group
  location = var.location

  lifecycle {
    prevent_destroy = true
  }
}

# Item 2: serverless workspace (computeMode cannot be changed later)
resource "azapi_resource" "prod_workspace" {
  type      = "Microsoft.Databricks/workspaces@2026-01-01"
  name      = var.prod_workspace_name
  parent_id = azurerm_resource_group.prod.id
  location  = azurerm_resource_group.prod.location

  body = {
    sku = {
      name = "premium"
    }
    properties = {
      computeMode = "Serverless"
    }
  }

  response_export_values = [
    "properties.workspaceId",
    "properties.workspaceUrl",
    "properties.computeMode"
  ]

  lifecycle {
    prevent_destroy = true
  }
}
