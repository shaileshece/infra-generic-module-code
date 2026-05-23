variable "kvs-dev-infra" {
  description = "the code of key vault"
  type = map(object({
    kv_name                       = string
    location                   = string
    resource_group_name        = string
    sku_name                   = string
    soft_delete_retention_days = number
    purge_protection_enabled   = bool
   }))
}