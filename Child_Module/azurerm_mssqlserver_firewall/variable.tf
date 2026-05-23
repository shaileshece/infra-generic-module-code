variable "mssql-firewall-acme-infra" {
  description = "firewall rule applied on mssql server for login"
  type = map(object({
    mssql_firewall_rule_name = string
    start_ip_address         = string
    end_ip_address           = string
    mssqlserver_name         = string
    resource_group_name      = string
  }))
}
