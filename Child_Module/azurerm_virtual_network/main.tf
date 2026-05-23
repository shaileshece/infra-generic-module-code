resource "azurerm_virtual_network" "dev-vnet-001" {
    for_each = var.vnets-acme-infra
    name = each.value.vnet_name
    location = each.value.location
    resource_group_name = each.value.resource_group_name
    address_space = each.value.address_space
    dns_servers = each.value.dns_servers
    edge_zone = each.value.edge_zone
    flow_timeout_in_minutes = each.value.flow_timeout_in_minutes

    dynamic "subnet" {
        for_each = each.value.subnets
        content {
        name = subnet.value.subnet_name
        address_prefixes = subnet.value.address_prefixes
        
    }
}
}
