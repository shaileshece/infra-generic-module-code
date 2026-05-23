variable "rgs-acme-infra" {
  description = "resource group code"
  type = map(object({
    resource_group_name       = string
    location   = string
    managed_by = optional(string)
    tags       = map(string)
  }))
}