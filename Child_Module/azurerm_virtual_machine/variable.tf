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