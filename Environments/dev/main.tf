module "resource_group" {
  source         = "../../Child_Module/azurerm_resource_group"
  rgs-acme-infra = var.rgs-acme-infra
}
module "virtual_network" {
  depends_on       = [module.resource_group]
  source           = "../../Child_Module/azurerm_virtual_network"
  vnets-acme-infra = var.vnets-acme-infra
}
module "public_ip" {
  depends_on = [ module.resource_group ]
  source = "../../Child_Module/azurerm_public_ip"
  pips-acme-infra = var.pips-acme-infra
}
module "network_interface" {
  depends_on = [ module.virtual_network ]
  source = "../../Child_Module/azurerm_network_interface"
  nics-acme-infra = var.nics-acme-infra
}
module "key_vault" {
  depends_on = [module.resource_group ]
  source = "../../Child_Module/azurerm_key_vault"
  kvs-dev-infra = var.kvs-dev-infra
}
module "key_vault_secrets" {
  depends_on = [ module.key_vault ]
  source = "../../Child_Module/azurerm_key_vault_secrets"
  kv-secrets-dev-infra = var.kv-secrets-dev-infra
}
module "linux_virtual_machine" {
  depends_on = [ module.network_interface ,module.key_vault_secrets ]
  source = "../../Child_Module/azurerm_virtual_machine"
  vms-acme-infra = var.vms-acme-infra
}
module "bastian_host" {
  depends_on = [ module.resource_group,module.virtual_network, module.public_ip]
  source = "../../Child_Module/azurerm_bastian_host"
  bastian-acme-infra = var.bastian-acme-infra
}
module "network_security_group" {
  depends_on = [ module.resource_group ]
  source = "../../Child_Module/network_security_group"
  nsg-acme-infra = var.nsg-acme-infra
}
module "nsg_association" {
  depends_on = [ module.network_security_group , module.network_interface ]
  source = "../../Child_Module/azurerm_nic_nsg_association"
  nsg-assoc-acme-infra = var.nsg-assoc-acme-infra
}
module "mssql_server" {
  depends_on = [ module.resource_group , module.key_vault_secrets ]
  source = "../../Child_Module/azurerm_mssql_server"
  mssqlserver-acme-infra = var.mssqlserver-acme-infra
}
module "mssql_database" {
  depends_on = [ module.mssql_server , module.key_vault_secrets]
  source = "../../Child_Module/azurerm_sql_database"
  mssqldb-acme-infra = var.mssqldb-acme-infra
}
module "mssql_server_firewall_rule" {
  depends_on = [ module.resource_group , module.mssql_server ]
  source = "../../Child_Module/azurerm_mssqlserver_firewall"
  mssql-firewall-acme-infra = var.mssql-firewall-acme-infra
}