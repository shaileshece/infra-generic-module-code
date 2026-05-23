variable "kv-secrets-dev-infra" {
  description = "the code of the key vault secrets"
  type = map(object({
    secrets_name        = string
    secrets_value       = string
    kv_name             = string
    resource_group_name = string
  }))
}
