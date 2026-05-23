resource "azurerm_mssql_database" "dev-mssqldb-001" {
  for_each     = var.mssqldb-acme-infra
  name         = each.value.mssqldb_name
  server_id    = data.azurerm_mssql_server.data-mssqlserver[each.key].id
  collation    = each.value.collation
  license_type = each.value.license_type
  max_size_gb  = each.value.max_size_gb
  sku_name     = each.value.sku_name
  enclave_type = each.value.enclave_type
}

