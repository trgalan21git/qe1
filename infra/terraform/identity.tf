data "azuread_client_config" "current" {}

# Item 3
resource "azuread_application" "test" {
  display_name = "sp-qe1-test"
  owners       = [data.azuread_client_config.current.object_id]
}

# Item 4
resource "azuread_service_principal" "test" {
  client_id = azuread_application.test.client_id
  owners    = [data.azuread_client_config.current.object_id]
}

# Item 5
resource "azuread_application" "prod" {
  display_name = "sp-qe1-prod"
  owners       = [data.azuread_client_config.current.object_id]
}

# Item 6
resource "azuread_service_principal" "prod" {
  client_id = azuread_application.prod.client_id
  owners    = [data.azuread_client_config.current.object_id]
}

# Item 7
resource "azuread_application_federated_identity_credential" "test" {
  application_id = azuread_application.test.id
  display_name   = "github-qe1-test"
  description    = "GitHub Actions, repo qe1, environment test"
  issuer         = "https://token.actions.githubusercontent.com"
  audiences      = ["api://AzureADTokenExchange"]
  subject        = var.oidc_subjects["test"]
}

# Item 8
resource "azuread_application_federated_identity_credential" "prod" {
  application_id = azuread_application.prod.id
  display_name   = "github-qe1-prod"
  description    = "GitHub Actions, repo qe1, environment prod"
  issuer         = "https://token.actions.githubusercontent.com"
  audiences      = ["api://AzureADTokenExchange"]
  subject        = var.oidc_subjects["prod"]
}
