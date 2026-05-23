resource "azurerm_network_interface_security_group_association" "dev-nsg-assoc-001" {
  for_each                  = var.nsg-assoc-acme-infra
  network_interface_id               = data.azurerm_network_interface.data-nic[each.key].id
  network_security_group_id = data.azurerm_network_security_group.data-nsg[each.key].id
}

