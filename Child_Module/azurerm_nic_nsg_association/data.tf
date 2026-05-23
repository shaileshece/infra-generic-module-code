data "azurerm_network_interface" "data-nic" {
  for_each             = var.nsg-assoc-acme-infra
  name                 = each.value.nic_name
  resource_group_name  = each.value.resource_group_name
}
data "azurerm_network_security_group" "data-nsg" {
  for_each            = var.nsg-assoc-acme-infra
  name                = each.value.nsg_name
  resource_group_name = each.value.resource_group_name
}