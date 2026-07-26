locals {
  subnet_configs = {
    vm = {
      name           = var.subnet_name
      address_prefix = var.subnet_address_prefix
      type           = "vm"
    }

    bastion = {
      name           = var.bastion_subnet_name
      address_prefix = var.bastion_subnet_address_prefix
      type           = "bastion"
    }
  }

  subnet_tags = merge(var.tags, {
    category = "subnet"
  })
}
