RGS = {
  rg1 = {
    name     = "rg_lab"
    location = "centralindia"
  }

  rg2 = {
    name     = "rg_humana"
    location = "centralindia"
  }

  rg3 = {
    name     = "rg_rumana"
    location = "centralindia"
  }
}

STG = {
  st1 = {
    name                = "storagelaptop"
    resource_group_name = "rg_lab"
    location            = "centralindia"
    account_tier        = "Standard"
    art                 = "LRS"
    cont_name           = "tfstatestorage"
    cat                 = "private"
  }
}

V_NETS = {
  vn1 = {
    name                = "vnet_laptop"
    location            = "centralindia"
    resource_group_name = "rg_lab"
    address_space       = ["11.0.0.0/16"]
  }
}

SUBNETS = {
  snet1 = {
    name                 = "frontend_subnet"
    resource_group_name  = "rg_lab"
    virtual_network_name = "vnet_laptop"
    address_prefixes     = ["11.0.1.0/24"]
  }

  snet2 = {
    name                 = "backend_subnet"
    resource_group_name  = "rg_lab"
    virtual_network_name = "vnet_laptop"
    address_prefixes     = ["11.0.2.0/24"]
  }
}


PUBLIC_IP = {
  pip1 = {
    name                = "pip_frontend"
    resource_group_name = "rg_lab"
    location            = "centralindia"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "pip_backend"
    resource_group_name = "rg_lab"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

linux_vm = {
  vm1 = {
    nic_name            = "nic_frontend"
    location            = "centralindia"
    resource_group_name = "rg_lab"
    nic_subnet_name     = "frontend_subnet"
    vnet_name           = "vnet_laptop"
    nic_pip_name        = "pip_frontend"
    vm_name             = "vmfrontend"
    vm_size             = "Standard_B2s"
    admin_username      = "roman"
    admin_password      = "roman@123"
  }


  vm2 = {
    nic_name            = "nic_backend"
    location            = "centralindia"
    resource_group_name = "rg_lab"
    nic_subnet_name     = "backend_subnet"
    vnet_name           = "vnet_laptop"
    nic_pip_name        = "pip_backend"
    vm_name             = "vmbackend"
    vm_size             = "Standard_B2s"
    admin_username      = "roman"
    admin_password      = "roman@123"

  }
}


