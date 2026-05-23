data "azurerm_key_vault" "data-kv" {
  for_each            = var.kv-secrets-dev-infra
  name                = each.value.kv_name
  resource_group_name = each.value.resource_group_name
}