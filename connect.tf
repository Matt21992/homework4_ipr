resource "yandex_vpc_network" "sigma-connect" {
  name = "sigma-connect"
}

resource "yandex_vpc_subnet" "sigma-subconnect" {
  name           = "sigma-subconnect"
  network_id     = yandex_vpc_network.sigma-connect.id
  v4_cidr_blocks = ["10.19.84.0/24"]
}

resource "yandex_vpc_security_group" "group" {
  name       = "group"
  network_id = yandex_vpc_network.sigma-connect.id

  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = [var.may_ssh]
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}
