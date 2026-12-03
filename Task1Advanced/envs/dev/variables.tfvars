# vm #####################################

vm_name  = "vm-dev"
cores    = 2
memory   = 2
ssh_keys = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDVKy3fR5Sa02YejL8tavBX1byYrvCdkl1RwxPo3LPen dev"

# network ################################

network_name          = "network-dev"
subnet_name           = "subnet-dev"
subnet_v4_cidr_blocks = ["192.168.10.0/24"]

# disk ###################################

disk_name = "boot-disk-dev"
