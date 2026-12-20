module "rg_m" {
  source = "../Resource_group"
  rg_a = var.resource_group_common
}

module "storage_m" {
    depends_on = [ module.rg_m ]
  source = "../Resource_Storage"
  sto = var.stoarage_common
}