variable "lb-acme-infra" {
  description = "the code of the load balancer"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    fe_ip_config_name   = string
    pip_name            = string
  }))
}