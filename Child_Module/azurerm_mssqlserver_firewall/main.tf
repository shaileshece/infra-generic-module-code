resource "azurerm_mssql_firewall_rule" "dev-mssql-firewall" {
  for_each         = var.mssql-firewall-acme-infra
  name             = each.value.mssql_firewall_rule_name
  server_id        = data.azurerm_mssql_server.data-mssqlserver[each.key].id
  start_ip_address = each.value.start_ip_address
  end_ip_address   = each.value.end_ip_address
}


