data "azurerm_key_vault" "data-kv" {
    for_each = var.mssqlserver-acme-infra
    name = each.value.kv_name
    resource_group_name = each.value.resource_group_name
}
data "azurerm_key_vault_secret" "data-admin-login" {
    for_each = var.mssqlserver-acme-infra
    name = each.value.admin_login
    key_vault_id = data.azurerm_key_vault.data-kv[each.key].id
}
data "azurerm_key_vault_secret" "data-admin-password" {
    for_each = var.mssqlserver-acme-infra
    name = each.value.admin_password
    key_vault_id = data.azurerm_key_vault.data-kv[each.key].id
}