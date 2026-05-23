resource "azurerm_key_vault_secret" "kv-secrets-001" {
  for_each     = var.kv-secrets-dev-infra
  name         = each.value.secrets_name
  value        = each.value.secrets_value
  key_vault_id = data.azurerm_key_vault.data-kv[each.key].id
}


