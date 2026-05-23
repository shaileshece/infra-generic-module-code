resource "azurerm_public_ip" "dev-pip-001" {
    for_each = var.pips-acme-infra
    name = each.value.pip_name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    allocation_method = each.value.allocation_method
}
