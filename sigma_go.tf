output "internal-ip" {
  value = yandex_compute_instance.virtual.network_interface[0].ip_address
}

output "external-ip" {
  value = yandex_compute_instance.virtual.network_interface[0].nat_ip_address
}
