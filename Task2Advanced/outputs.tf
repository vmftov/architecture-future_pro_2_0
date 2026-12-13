output "vm_id" {
  description = "ID виртуальной машины"
  value       = module.vm_module.vm_id
}

output "vm_name" {
  description = "Имя виртуальной машины"
  value       = module.vm_module.vm_name
}

output "vm_internal_ip" {
  description = "Внутренний IP-адрес виртуальной машины"
  value       = module.vm_module.vm_internal_ip
}

output "vm_public_ip" {
  description = "Внешний (публичный) IP-адрес виртуальной машины"
  value       = module.vm_module.vm_public_ip
}

output "disk_name" {
  description = "Имя загрузочного диска"
  value       = module.vm_module.disk_name
}

output "disk_id" {
  description = "ID загрузочного диска"
  value       = module.vm_module.disk_id
}

output "subnet_name" {
  description = "Имя подсети"
  value       = yandex_vpc_subnet.subnet-1.name
}

output "subnet_id" {
  description = "ID подсети"
  value       = module.vm_module.subnet_id
}
