resource "azurerm_network_security_group" "dev-nsg-001" {
  for_each            = var.nsg-acme-infra
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  dynamic "security_rule" {
    for_each = each.value.security_rules
    content {
      name                         = security_rule.value.security_rule_name
      priority                     = security_rule.value.priority
      description                  = "nsg security rule for linux virtual machine"
      direction                    = security_rule.value.direction
      access                       = security_rule.value.accesss
      protocol                     = security_rule.value.protocol
      source_port_range            = security_rule.value.source_port_range
      source_port_ranges           = security_rule.value.source_port_ranges
      destination_port_range       = security_rule.value.destination_port_range
      destination_port_ranges      = security_rule.value.destination_port_ranges
      source_address_prefix        = security_rule.value.source_address_prefix
      source_address_prefixes      = security_rule.value.source_address_prefixes
      destination_address_prefix   = security_rule.value.destination_address_prefix
      destination_address_prefixes = security_rule.value.destination_address_prefixes
    }
  }
}
