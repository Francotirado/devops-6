data "yandex_compute_image" "ubuntu-2004-lts" {
  family = var.image_name
}

resource "yandex_compute_instance" "web" {  
  count = 2

  name        = "${var.vm_name}-${count.index + 1}"
  hostname    = "${var.vm_name}-${count.index + 1}"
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

  depends_on = [ yandex_compute_instance.db] 
}

