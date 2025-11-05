resource "yandex_compute_disk" "hdd"{
  count = 3

  name = "disk-${count.index+1}"
  type = var.disk_type
  zone = var.default_zone
  size = 1
}

resource "yandex_compute_instance" "storage" {
  name = var.vm_storage_name
  hostname    = var.vm_storage_name
  platform_id = var.platform

    resources {
    cores         = var.vm_resources.web.cores
    memory        = var.vm_resources.web.memory
    core_fraction = var.vm_resources.web.core_fraction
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

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.hdd
    content {
      disk_id = secondary_disk.value.id
    }
  }
}
