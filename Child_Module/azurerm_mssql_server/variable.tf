variable "mssqlserver-acme-infra" {
    description = "the code of mssqlserver"
    type = map(object({
    mssqlserver_name = string
    location = string
    resource_group_name = string
    kv_name = string
    version = string
    minimum_tls_version = string
    admin_login = string
    admin_password = string
    }))
}