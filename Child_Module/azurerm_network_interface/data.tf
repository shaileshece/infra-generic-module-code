data "azurerm_subnet" "data-subnet" {
  for_each             = var.nics-acme-infra
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

# data "azurerm_public_ip" "data-pip" {
#   for_each            = var.nics-acme-infra
#   name                = each.value.pip_name
#   resource_group_name = each.value.resource_group_name
# }

# azurerm_subnet.data-subnet[subnet1].id