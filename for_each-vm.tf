variable "each_vm" {
  type = list(object({  vm_name=string, cpu=number, ram=number, disk_volume=number }))
  default = [{vm_name="main", cpu=2, ram=2, disk_volume=20}, {vm_name="replica", cpu=2, ram=1, disk_volume=50}]
}

resource "yandex_compute_instance" "db" {
  for_each = {
    for vm in var.each_vm: vm.vm_name => vm
  }
  name        = each.key
  hostname    = each.key
  platform_id = var.platform

    resources {
    cores         = each.value.cpu
    memory        = each.value.ram
    core_fraction = each.value.disk_volume
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu-2004-lts.image_id
    }
 }

  metadata = {
    serial-port-enable = 1  
    ssh-keys = "ubuntu:${file(var.vms_ssh_root_key)}"
  }

  scheduling_policy {
    preemptible = true
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
    security_group_ids = [yandex_vpc_security_group.example.id]
  }
  allow_stopping_for_update = true
}
