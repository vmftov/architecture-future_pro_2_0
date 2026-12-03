output "vm_id" {
  value = yandex_compute_instance.vm.id
}

output "vm_name" {
  value = yandex_compute_instance.vm.name
}

output "vm_internal_ip" {
  value = yandex_compute_instance.vm.network_interface.0.ip_address
}

output "vm_public_ip" {
  value = yandex_compute_instance.vm.network_interface.0.nat_ip_address
}

output "disk_name" {
  value = yandex_compute_disk.boot-disk-1.name
}

output "disk_id" {
  value = yandex_compute_disk.boot-disk-1.id
}

output "subnet_name" {
  value = yandex_vpc_subnet.subnet-1.name
}

output "subnet_id" {
  value = yandex_vpc_subnet.subnet-1.id
}
