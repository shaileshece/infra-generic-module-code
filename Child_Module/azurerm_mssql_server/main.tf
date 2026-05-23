resource "azurerm_mssql_server" "dev-sqlserver-001" {
    for_each = var.mssqlserver-acme-infra
    name = each.value.mssqlserver_name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    version = each.value.version
    administrator_login = data.azurerm_key_vault_secret.data-admin-login[each.key].value
    administrator_login_password = data.azurerm_key_vault_secret.data-admin-password[each.key].value
    minimum_tls_version = each.value.minimum_tls_version
}
