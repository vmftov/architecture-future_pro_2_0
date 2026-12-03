# vm #####################################

vm_name  = "vm-stage"
cores    = 4
memory   = 8
ssh_keys = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB+qJxOHTCeolWrorlMBmooOUKbpzJgfU/BTPDE9pceb stage"

# network ################################

network_name          = "network-stage"
subnet_name           = "subnet-stage"
subnet_v4_cidr_blocks = ["192.168.30.0/24"]

# disk ###################################

disk_name = "boot-disk-stage"
