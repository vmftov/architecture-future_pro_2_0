variable "zone" {
  type        = string
  description = "Зона доступности"
  default     = "ru-central1-d"
}

# vm #####################################

variable "vm_name" {
  type        = string
  description = "Наименование VM"
  default     = "vm"
}

variable "platform_id" {
  type        = string
  description = "Платформа VM"
  default     = "standard-v3"
}

variable "cores" {
  type        = number
  description = "Кол-во vCPU"
}

variable "memory" {
  type        = number
  description = "Объем RAM"
}

variable "ssh_keys" {
  type        = string
  description = "Имя пользователя и SSH-ключ"
}

# network ################################

variable "network_name" {
  type        = string
  description = "Имя сети"
  default     = "network1"
}

variable "subnet_name" {
  type        = string
  description = "Имя подсети"
}

variable "nat" {
  type        = bool
  description = "Флаг доступа в интернет"
  default     = true
}

variable "subnet_v4_cidr_blocks" {
  type        = list(string)
  description = "Список блоков внутренних IPv4-адресов"
  default     = ["192.168.10.0/24"]
}

# disk ###################################

variable "disk_name" {
  type        = string
  description = "Имя загрузочного диска"
}

variable "disk_image_family" {
  type        = string
  description = "ОС загрузочного диска"
  default     = "ubuntu-2204-lts"
}

variable "disk_type" {
  type        = string
  description = "Тип загрузочного диска"
  default     = "network-ssd"
}

variable "disk_size" {
  type        = number
  description = "Размер загрузочного диска"
  default     = 10
}
