resource "azurerm_resource_group" "dev-rg-001" {
  for_each   = var.rgs-acme-infra
  name       = each.value.resource_group_name
  location   = each.value.location
  managed_by = each.value.managed_by
  tags       = each.value.tags
}

