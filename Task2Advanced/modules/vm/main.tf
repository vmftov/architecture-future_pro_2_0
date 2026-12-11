terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.96.0"
    }
  }
  required_version = "~> 1.15.0"
}

# disk ###################################

data "yandex_compute_image" "disk_image" {
  family = var.disk.image_family
}

resource "yandex_compute_disk" "boot-disk-1" {
  name     = var.disk.name
  type     = var.disk.type
  zone     = var.zone
  size     = var.disk.size
  image_id = data.yandex_compute_image.disk_image.image_id
}

# vm #####################################

resource "yandex_compute_instance" "vm" {
  name        = var.vm_name
  zone        = var.zone
  platform_id = var.platform_id

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot-disk-1.id
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.nat
  }

  metadata = {
    ssh-keys = var.ssh_keys
  }
}
