variable "rgs-acme-infra" {
  description = "resource group code"
  type = map(object({
    resource_group_name = string
    location            = string
    managed_by          = string
    tags                = map(string)
  }))
}
variable "vnets-acme-infra" {
  description = "virtual network code"
  type = map(object({
    vnet_name               = string
    location                = string
    resource_group_name     = string
    address_space           = list(string)
    dns_servers             = optional(list(string))
    edge_zone               = optional(string)
    flow_timeout_in_minutes = optional(number)

    subnets = map(object({
      subnet_name      = string
      address_prefixes = list(string)
    }))
  }))
}
variable "pips-acme-infra" {
  description = "the code of public ip"
  type = map(object({
    pip_name            = string
    location            = string
    resource_group_name = string
    allocation_method   = string
  }))
}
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
      ip_config_name                                     = string
      private_ip_address_allocation                      = string
      private_ip_address_version                         = optional(string)
      primary                                            = optional(string)
      private_ip_address                                 = optional(string)
      gateway_load_balancer_frontend_ip_configuration_id = optional(string)
    }))

  }))
}
variable "kvs-dev-infra" {
  description = "the code of key vault"
  type = map(object({
    kv_name                    = string
    location                   = string
    resource_group_name        = string
    sku_name                   = string
    soft_delete_retention_days = number
    purge_protection_enabled   = bool

  }))
}
variable "kv-secrets-dev-infra" {
  description = "the code of the key vault secrets"
  type = map(object({
    secrets_name        = string
    secrets_value       = string
    kv_name             = string
    resource_group_name = string
  }))
}
variable "vms-acme-infra" {
  description = "the code of linux virtual machine"
  type = map(object({
    nic_name                        = string
    resource_group_name             = string
    kv_name                         = string
    admin_username                  = string
    admin_password                  = string
    vm_name                         = string
    location                        = string
    size                            = string
    disable_password_authentication = bool
    os_disks = map(object
      ({
        storage_account_type = string
        caching              = string
      })
    )
    source_image_references = map(object
      ({
        publisher = string
        offer     = string
        version   = string
        sku       = string
      })
    )
  }))
}
variable "bastian-acme-infra" {
  description = "the code of bastian host"
  type = map(object({
    bastion_name              = string
    location                  = string
    resource_group_name       = string
    subnet_name               = string
    virtual_network_name      = string
    pip_name                  = string
    copy_paste_enabled        = optional(string)
    file_copy_enabled         = optional(string)
    sku                       = optional(string)
    ip_connect_enabled        = optional(string)
    kerberos_enabled          = optional(string)
    scale_units               = optional(string)
    shareable_link_enabled    = optional(string)
    tunneling_enabled         = optional(string)
    session_recording_enabled = optional(string)
    virtual_network_id        = optional(string)
    zones                     = optional(list(string))
    tags                      = optional(map(string))
    ip_configurations = optional(map(object({
      ip_config_name = string
      }))
    )
  }))
}
variable "nsg-acme-infra" {
  description = "the code of nsg"
  type = map(object({
    nsg_name            = string
    location            = string
    resource_group_name = string
    security_rules = optional(list(object({
      security_rule_name           = string
      priority                     = number
      direction                    = string
      accesss                      = string
      protocol                     = string
      source_port_range            = string
      source_port_ranges           = optional(list(string))
      destination_port_range       = string
      destination_port_ranges      = optional(list(string))
      source_address_prefix        = string
      source_address_prefixes      = optional(list(string))
      destination_address_prefix   = string
      destination_address_prefixes = optional(list(string))

    })))
  }))
}
variable "nsg-assoc-acme-infra" {
  description = "the code od nsg association"
  type = map(object({
    nic_name            = string
    resource_group_name = string
    nsg_name            = string
  }))
}
variable "mssqlserver-acme-infra" {
  description = "the code of mssqlserver"
  type = map(object({
    mssqlserver_name    = string
    location            = string
    resource_group_name = string
    kv_name             = string
    version             = string
    minimum_tls_version = string
    admin_login         = string
    admin_password      = string
  }))
}
variable "mssqldb-acme-infra" {
  description = "the code of mssql database"
  type = map(object({
    mssqldb_name        = string
    collation           = string
    license_type        = string
    max_size_gb         = number
    sku_name            = string
    enclave_type        = string
    mssqlserver_name    = string
    resource_group_name = string
  }))
}
variable "mssql-firewall-acme-infra" {
  description = "firewall rule applied on mssql server for login"
  type = map(object({
    mssql_firewall_rule_name = string
    start_ip_address         = string
    end_ip_address           = string
    mssqlserver_name         = string
    resource_group_name      = string
  }))
}
