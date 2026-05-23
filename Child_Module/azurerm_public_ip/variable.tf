variable "pips-acme-infra" {
    description = "the code of public ip"
    type = map(object({
  pip_name = string
    location = string
    resource_group_name = string
    allocation_method = string
    }))
}