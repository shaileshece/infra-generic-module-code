resource "azurerm_bastion_host" "dev-bastian-001" {
  for_each                  = var.bastian-acme-infra
  name                      = each.value.bastion_name
  location                  = each.value.location
  resource_group_name       = each.value.resource_group_name
  copy_paste_enabled        = each.value.copy_paste_enabled
  file_copy_enabled         = each.value.file_copy_enabled
  sku                       = each.value.sku
  ip_connect_enabled        = each.value.ip_connect_enabled
  kerberos_enabled          = each.value.kerberos_enabled
  scale_units               = each.value.scale_units
  shareable_link_enabled    = each.value.shareable_link_enabled
  tunneling_enabled         = each.value.tunneling_enabled
  session_recording_enabled = each.value.session_recording_enabled
  virtual_network_id        = each.value.virtual_network_id
  zones                     = each.value.zones
  tags                      = each.value.tags
  dynamic "ip_configuration" {
    for_each = each.value.ip_configurations
    content {
      name                 = ip_configuration.value.ip_config_name
      subnet_id            = data.azurerm_subnet.data-subnet[each.key].id
      public_ip_address_id = data.azurerm_public_ip.data-pip[each.key].id
    }

  }
}
