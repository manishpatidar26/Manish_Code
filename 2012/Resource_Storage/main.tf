resource "azurerm_storage_account" "storage" {

  for_each                 = var.sto
  name                     = each.value.s_name
  resource_group_name      = each.value.r_name
  location                 = each.value.s_l
  account_tier             = each.value.a_t
  account_replication_type = each.value.ac_re_t
}
