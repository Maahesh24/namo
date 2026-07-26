module "azurerm_resource_group" {
  source = "./modules/azurerm_resource_group"

  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "azurerm_resource_vnet" {
  source = "./modules/azurerm_resource_vnet"

  name                = var.vnet_name
  location            = var.location
  resource_group_name = module.azurerm_resource_group.name
  address_space       = var.address_space
  tags                = var.tags
}

module "azurerm_key_vault" {
  source = "./modules/azurerm_key_vault"

  name                            = var.key_vault_name
  location                        = var.location
  resource_group_name             = module.azurerm_resource_group.name
  sku_name                        = var.key_vault_sku
  purge_protection_enabled        = var.key_vault_purge_protection_enabled
  enabled_for_disk_encryption     = var.key_vault_enabled_for_disk_encryption
  enabled_for_deployment          = var.key_vault_enabled_for_deployment
  enabled_for_template_deployment = var.key_vault_enabled_for_template_deployment
  tags                            = var.tags
}

module "azurerm_key_vault_secret" {
  source = "./modules/azurerm_key_vault_secret"

  name         = var.vm_password_secret_name
  value        = var.vm_password_secret_value
  key_vault_id = module.azurerm_key_vault.id
  content_type = "password"
  tags         = var.tags
}

data "azurerm_key_vault_secret" "vm_password" {
  depends_on   = [module.azurerm_key_vault_secret]
  name         = module.azurerm_key_vault_secret.name
  key_vault_id = module.azurerm_key_vault.id
}

module "azurerm_resource_subnet" {
  source = "./modules/azurerm_resource_subnet"

  for_each = local.subnet_configs

  name                = each.value.name
  resource_group_name = module.azurerm_resource_group.name
  vnet_name           = module.azurerm_resource_vnet.name
  address_prefix      = each.value.address_prefix
  tags                = local.subnet_tags
}

module "azurerm_resource_bastion" {
  source = "./modules/azurerm_resource_bastion"

  name                = var.bastion_name
  location            = var.location
  resource_group_name = module.azurerm_resource_group.name
  bastion_subnet_id   = module.azurerm_resource_subnet["bastion"].id
  public_ip_name      = var.bastion_public_ip_name
  tags                = var.tags
}

module "azurerm_resource_pip" {
  source = "./modules/azurerm_resource_pip"

  name                = var.public_ip_name
  location            = var.location
  resource_group_name = module.azurerm_resource_group.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

module "azurerm_resource_nic" {
  source = "./modules/azurerm_resource_nic"

  name                = var.nic_name
  location            = var.location
  resource_group_name = module.azurerm_resource_group.name
  subnet_id           = module.azurerm_resource_subnet["vm"].id
  public_ip_id        = module.azurerm_resource_pip.id
  tags                = var.tags
}

module "azurerm_linux_vm" {
  source = "./modules/azurerm_linux_vm"

  name                 = var.vm_name
  location             = var.location
  resource_group_name  = module.azurerm_resource_group.name
  size                 = var.vm_size
  admin_username       = var.admin_username
  admin_ssh_public_key = var.admin_ssh_public_key
  admin_password       = data.azurerm_key_vault_secret.vm_password.value
  network_interface_id = module.azurerm_resource_nic.id
  tags                 = var.tags
}
