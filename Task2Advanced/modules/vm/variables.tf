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

variable "subnet_id" {
  type        = string
  description = "Идентификатор подсети"
}

variable "nat" {
  type        = bool
  description = "Флаг доступа в интернет"
  default     = true
}

# disk ###################################

variable "disk" {
  description = "Конфигурация загрузочного диска"
  type = object({
    name         = string
    image_family = optional(string, "ubuntu-2204-lts")
    type         = optional(string, "network-ssd")
    size         = optional(number, 10)
  })
}
