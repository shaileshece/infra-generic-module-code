data "azurerm_mssql_server" "data-mssqlserver" {
  for_each            = var.mssqldb-acme-infra
  name                = each.value.mssqlserver_name
  resource_group_name = each.value.resource_group_name
}

# output "id" {
#   value = data.azurerm_mssql_server.example.id
# }
