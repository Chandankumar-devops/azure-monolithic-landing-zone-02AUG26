module "resource_group" {
  source = "../../Modules/Azurerm_Resource_group"
  rgs    = var.RGS
}

module "storage" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_storage"
  storage    = var.STG

}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../Modules/Azurerm_Virtual_network"
  vnets      = var.V_NETS
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../Modules/Azurerm_Subnet"
  subnets    = var.SUBNETS
}

module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_Public_IP"
  public_ip  = var.PUBLIC_IP
}

module "virtual_machine" {
  depends_on = [module.public_ip , module.subnet]
  source     = "../../Modules/azurerm_linux_virtual_machine"
  vm         = var.linux_vm
}

 