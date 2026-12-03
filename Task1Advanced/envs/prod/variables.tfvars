# vm #####################################

vm_name  = "vm-prod"
cores    = 8
memory   = 16
ssh_keys = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG1GTz00JnBtj8VYY7mLgDxo6EeggCrSYNXgH/tyafBY prod"

# network ################################

network_name          = "network-prod"
subnet_name           = "subnet-prod"
subnet_v4_cidr_blocks = ["192.168.20.0/24"]

# disk ###################################

disk_name = "boot-disk-prod"
