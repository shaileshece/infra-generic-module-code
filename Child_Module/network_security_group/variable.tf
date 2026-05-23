variable "nsg-acme-infra" {
    description = "the code of nsg"
    type = map(object({
        nsg_name            = string
        location            = string
        resource_group_name = string
        security_rules      = optional(list(object({
            security_rule_name = string
            priority = number
            direction = string
            accesss = string
            protocol = string
            source_port_range = string
            source_port_ranges = optional(list(string))
            destination_port_range = string
            destination_port_ranges = optional(list(string))
            source_address_prefix = string
            source_address_prefixes = optional(list(string))
            destination_address_prefix = string
            destination_address_prefixes = optional(list(string))

        })))
    }))
}