data "azurerm_network_interface" "data-nic" {
  for_each            = var.vms-acme-infra
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}
data "azurerm_key_vault" "data-kv" {
  for_each            = var.vms-acme-infra
  name                = each.value.kv_name
  resource_group_name = each.value.resource_group_name
}
data "azurerm_key_vault_secret" "data-username" {
  for_each     = var.vms-acme-infra
  name         = each.value.admin_username
  key_vault_id = data.azurerm_key_vault.data-kv[each.key].id
}
data "azurerm_key_vault_secret" "data-password" {
  for_each     = var.vms-acme-infra
  name         = each.value.admin_password
  key_vault_id = data.azurerm_key_vault.data-kv[each.key].id
}