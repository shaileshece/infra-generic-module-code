variable "nsg-assoc-acme-infra" {
  description = "the code od nsg association"
  type = map(object({
    nic_name  = string
    resource_group_name  = string
    nsg_name = string
  }))
}
