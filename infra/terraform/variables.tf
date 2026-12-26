variable "subscription_id" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "databricks_account_id" {
  type = string
}

variable "metastore_id" {
  type = string
}

variable "location" {
  type = string
}

variable "prod_resource_group" {
  type = string
}

variable "prod_workspace_name" {
  type = string
}

variable "test_resource_group" {
  type = string
}

variable "test_workspace_name" {
  type = string
}

variable "oidc_subjects" {
  description = "Exact GitHub OIDC subject for each environment"
  type        = map(string)
}
