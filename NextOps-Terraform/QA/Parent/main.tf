module "rg_module" {
  source   = "../../Child/Resource_group"
  child_rg = var.parent_rg

}

module "vnet_module" {
  source     = "../../Child/Vnet"
  child_vnet = var.parent_vnet
  depends_on = [module.rg_module]

}

module "subnet_module" {
  source       = "../../Child/Subnet"
  child_subnet = var.parent_subnet
  depends_on   = [module.vnet_module]

}

module "pip_module" {
  source     = "../../Child/PIP"
  child_pip  = var.parent_pip
  depends_on = [module.rg_module]
}

module "nsg_module" {
  source     = "../../Child/NSG"
  child_nsg  = var.parent_nsg
  depends_on = [module.rg_module]

}

module "nic_module" {
  source     = "../../Child/NIC"
  child_nic  = var.parent_nic
  depends_on = [module.rg_module, module.subnet_module, module.pip_module]

}

module "vm_module" {
  source     = "../../Child/VM"
  child_vm   = var.parent_vm
  depends_on = [module.rg_module, module.subnet_module, module.pip_module, module.nic_module]

}
