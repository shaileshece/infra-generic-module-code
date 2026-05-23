resource "azurerm_lb" "dev-lb-001" {
  for_each            = var.lb-acme-infra
  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "frontend_ip_configuration" {
    for_each = each.value.frontend_ip_configurations
    content {
      name                 = frontend_ip_configuration.value.fe_ip_config_name
      public_ip_address_id = data.azurerm_public_ip.dat-pip[each.key].id

    }
  }
}


