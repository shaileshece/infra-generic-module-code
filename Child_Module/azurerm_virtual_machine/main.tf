

resource "azurerm_linux_virtual_machine" "dev-vm-001" {
  for_each                        = var.vms-acme-infra
  name                            = each.value.vm_name
  location                        = each.value.location
  resource_group_name             = each.value.resource_group_name
  size                            = each.value.size
  admin_username                  = data.azurerm_key_vault_secret.data-username[each.key].value
  admin_password                  = data.azurerm_key_vault_secret.data-password[each.key].value
  disable_password_authentication = each.value.disable_password_authentication
  network_interface_ids           = [data.azurerm_network_interface.data-nic[each.key].id]
  dynamic "os_disk" {
    for_each = each.value.os_disks
    content {
      storage_account_type = os_disk.value.storage_account_type
      caching              = os_disk.value.caching
    }

  }
  dynamic "source_image_reference" {
    for_each = each.value.source_image_references
    content {
      offer     = source_image_reference.value.offer
      publisher = source_image_reference.value.publisher
      version   = source_image_reference.value.version
      sku       = source_image_reference.value.sku
    }

  }
}

