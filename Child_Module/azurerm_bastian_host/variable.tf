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
