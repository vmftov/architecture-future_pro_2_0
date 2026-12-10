# network ################################

resource "yandex_vpc_network" "network-1" {
  name = var.network_name
}

resource "yandex_vpc_subnet" "subnet-1" {
  name           = "${var.network_name}-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.network-1.id
  v4_cidr_blocks = var.subnet_v4_cidr_blocks
}

# vm_module ##############################

module "vm_module" {
  source = "./modules/vm"

  zone = var.zone

  subnet_id = yandex_vpc_subnet.subnet-1.id
  nat       = var.nat

  disk = var.disk

  vm_name     = var.vm_name
  platform_id = var.platform_id
  cores       = var.cores
  memory      = var.memory
  ssh_keys    = var.ssh_keys
}