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