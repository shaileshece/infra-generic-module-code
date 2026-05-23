variable "nics-acme-infra" {
  description = "the code of network interface"
  type = map(object({
    nic_name                       = string
    location                       = string
    resource_group_name            = string
    subnet_name                    = string
    virtual_network_name           = string
    pip_name                       = optional(string)
    auxiliary_mode                 = optional(string)
    auxiliary_sku                  = optional(string)
    dns_servers                    = optional(list(string))
    edge_zone                      = optional(string)
    ip_forwarding_enabled          = optional(string)
    accelerated_networking_enabled = optional(string)
    internal_dns_name_label        = optional(string)
    tags                           = optional(map(string))
    ip_configurations = map(object({
      ip_config_name                = string
      private_ip_address_allocation = string
      private_ip_address_version    = optional(string)
      primary                       = optional(string)
      private_ip_address            = optional(string)
      gateway_load_balancer_frontend_ip_configuration_id = optional(string)
    }))

  }))
}
