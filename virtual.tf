resource "yandex_compute_instance" "virtual" {
  name        = "virtual"
  hostname    = "virtual"
  platform_id = "standard-v3"

  resources {
    cores         = 2
    memory        = 1
    core_fraction = 20
  }

  boot_disk {
    initialize_params {
      image_id = "fd8n24anq74mi1p5ln3h"
      type     = "network-hdd"
      size     = 10
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.sigma-subconnect.id
    ip_address         = "10.19.84.52"
    nat                = true
    security_group_ids = [yandex_vpc_security_group.group.id]
  }

  metadata = {
    enable-oslogin = "false"
    user-data = "#cloud-config\n${yamlencode({
      users = [{
        name  = "matt"
        shell = "/bin/bash"
        ssh_authorized_keys = [
          trimspace(file(pathexpand(var.key)))
        ]
      }]
      ssh_pwauth = false
    })}"
  }
}
