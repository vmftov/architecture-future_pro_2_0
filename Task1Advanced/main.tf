module "vm_module" {
  source = "./modules/vm"

  zone = var.zone

  network_name          = var.network_name
  subnet_name           = var.subnet_name
  nat                   = var.nat
  subnet_v4_cidr_blocks = var.subnet_v4_cidr_blocks

  disk_name         = var.disk_name
  disk_image_family = var.disk_image_family
  disk_type         = var.disk_type
  disk_size         = var.disk_size

  vm_name     = var.vm_name
  platform_id = var.platform_id
  cores       = var.cores
  memory      = var.memory
  ssh_keys    = var.ssh_keys
}