output "id" {
  value = oci_core_instance.instance.id
}

output "private_ip" {
  value = oci_core_instance.instance.private_ip
}

output "public_ip" {
  value = oci_core_public_ip.public_ip.ip_address
}

output "public_ipv6" {
  value = oci_core_ipv6.public_ipv6.ip_address
}
