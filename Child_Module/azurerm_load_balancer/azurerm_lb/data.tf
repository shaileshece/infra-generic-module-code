data "azurerm_public_ip" "data-pip" {
  for_each            = var.lb-acme-infra
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}