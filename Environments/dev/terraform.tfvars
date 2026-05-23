rgs-acme-infra = {
  rg1 = {
    resource_group_name = "rg-acme-infra-dan"
    location            = "japanwest"
    managed_by          = "dan_community"
    tags = {
      owner       = "acme-organization"
      environment = "development"
    }
  }
}
vnets-acme-infra = {
  vnet1 = {
    vnet_name           = "vnet-acme-infra-dan"
    location            = "japanwest"
    resource_group_name = "rg-acme-infra-dan"
    address_space       = ["10.0.0.0/16"]
    subnets = {
      subnet1 = {
        subnet_name      = "subnet-acme-infra-dan"
        address_prefixes = ["10.0.1.0/24"]
      }
      subnet2 = {
        subnet_name      = "AzureBastionSubnet"
        address_prefixes = ["10.0.2.0/24"]
      }
    }
  }
}

pips-acme-infra = {
  pip1 = {
    pip_name            = "pip-acme-infra-dan"
    location            = "japanwest"
    resource_group_name = "rg-acme-infra-dan"
    allocation_method   = "Static"
  }
  # pip2 = {
  #   pip_name            = "pip-acme-infra-dan1"
  #   location            = "japanwest"
  #   resource_group_name = "rg-acme-infra-dan"
  #   allocation_method   = "Static"
  # }
}
nics-acme-infra = {
  nic1 = {
    nic_name             = "nics-acme-infra-dan"
    location             = "japanwest"
    resource_group_name  = "rg-acme-infra-dan"
    subnet_name          = "subnet-acme-infra-dan"
    virtual_network_name = "vnet-acme-infra-dan"
    # pip_name             = "pip-acme-infra-dan1"
    tags = {
      environment = "dev"
    }
    ip_configurations = {
      ip_config1 = {
        ip_config_name                = "ip-config-dan"
        private_ip_address_allocation = "Dynamic"
      }
    }
} }
kvs-dev-infra = {
  kv1 = {
    kv_name                    = "kv-acme-infra-dan"
    location                   = "japanwest"
    resource_group_name        = "rg-acme-infra-dan"
    sku_name                   = "standard"
    soft_delete_retention_days = 7
    purge_protection_enabled   = false
} }
kv-secrets-dev-infra = {
  kv-secret1 = {
    secrets_name        = "vm-username"
    secrets_value       = "danial123"
    kv_name             = "kv-acme-infra-dan"
    resource_group_name = "rg-acme-infra-dan"
  }
  kv-secret2 = {
    secrets_name        = "vm-password"
    secrets_value       = "danial@123"
    kv_name             = "kv-acme-infra-dan"
    resource_group_name = "rg-acme-infra-dan"
  }
  kv-secret3 = {
    secrets_name        = "sql-username"
    secrets_value       = "danial123"
    kv_name             = "kv-acme-infra-dan"
    resource_group_name = "rg-acme-infra-dan"
  }
  kv-secret4 = {
    secrets_name        = "sql-password"
    secrets_value       = "danial@123"
    kv_name             = "kv-acme-infra-dan"
    resource_group_name = "rg-acme-infra-dan"
  }
}
vms-acme-infra = {
  vm1 = {
    nic_name                        = "nics-acme-infra-dan"
    resource_group_name             = "rg-acme-infra-dan"
    kv_name                         = "kv-acme-infra-dan"
    admin_username                  = "vm-username"
    admin_password                  = "vm-password"
    vm_name                         = "vm-acme-infra-dan"
    location                        = "japanwest"
    size                            = "Standard_B2ats_v2"
    disable_password_authentication = false
    os_disks = {
      os_disk1 = {
        storage_account_type = "Standard_LRS"
        caching              = "ReadWrite"
      }
    }
    source_image_references = {
      source_image_reference1 = {
        publisher = "canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        version   = "latest"
        sku       = "22_04-lts"
      }
    }
} }
bastian-acme-infra = {
  bastian1 = {
    bastion_name         = "bastian-acme-infra-dan"
    location             = "japanwest"
    resource_group_name  = "rg-acme-infra-dan"
    subnet_name          = "AzureBastionSubnet"
    virtual_network_name = "vnet-acme-infra-dan"
    pip_name             = "pip-acme-infra-dan"
    tags = {
      env = "dev"
    }
    ip_configurations = {
      ip_configuration1 = {
        ip_config_name = "ip-config-dan1"
      }
    }
  }
}
nsg-acme-infra = {
  nsg1 = {
    nsg_name            = "nsg-acme-infra-dan"
    location            = "japanwest"
    resource_group_name = "rg-acme-infra-dan"
    security_rules = [{
      security_rule_name         = "security-rule-acme-infra-dan"
      priority                   = "100"
      direction                  = "Inbound"
      accesss                    = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "*"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }]
  }

}
nsg-assoc-acme-infra = {
  nsg-assoc1 = {
    nic_name            = "nics-acme-infra-dan"
    resource_group_name = "rg-acme-infra-dan"
    nsg_name            = "nsg-acme-infra-dan"
  }
}
mssqlserver-acme-infra = {
  mssql_server1 = {
    mssqlserver_name    = "mssqlserver-acme-infra-dan"
    location            = "centralindia"
    resource_group_name = "rg-acme-infra-dan"
    kv_name             = "kv-acme-infra-dan"
    version             = "12.0"
    minimum_tls_version = "1.2"
    admin_login         = "sql-username"
    admin_password      = "sql-password"
  }
}
mssqldb-acme-infra = {
  mssqldb1 = {
    mssqldb_name        = "mssqldb-acme-infra-dan"
    collation           = "SQL_Latin1_General_CP1_CI_AS"
    license_type        = "LicenseIncluded"
    max_size_gb         = 2
    sku_name            = "S0"
    enclave_type        = "VBS"
    mssqlserver_name    = "mssqlserver-acme-infra-dan"
    resource_group_name = "rg-acme-infra-dan"
  }
}
mssql-firewall-acme-infra = {
  mssql-firewall1 = {
    mssql_firewall_rule_name = "mssqlfilrewallrule-acme-infra-dan"
    start_ip_address         = "0.0.0.0"
    end_ip_address           = "0.0.0.0"
    mssqlserver_name         = "mssqlserver-acme-infra-dan"
    resource_group_name      = "rg-acme-infra-dan"
  }
}
