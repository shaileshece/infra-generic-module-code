variable "vnets-acme-infra" {
  description = "virtual network code"
  type = map(object({
    vnet_name                    = string
    location                = string
    resource_group_name     = string
    address_space           = list(string)
    dns_servers             = optional(list(string))
    edge_zone               = optional(string)
    flow_timeout_in_minutes = optional(number)
  
  subnets  = map(object({
    subnet_name             = string
    address_prefixes = list(string)
  }))
  }))
}
