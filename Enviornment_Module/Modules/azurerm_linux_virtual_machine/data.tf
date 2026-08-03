data "azurerm_subnet" "subnet" {
  for_each             = var.vm
  name                 = each.value.nic_subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_public_ip" "PIP" {
  for_each            = var.vm
  name                = each.value.nic_pip_name
  resource_group_name = each.value.resource_group_name
}



