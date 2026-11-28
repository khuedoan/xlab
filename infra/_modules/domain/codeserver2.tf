resource "cloudflare_record" "codeserver2" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "A"
  name    = "codeserver2"
  content = var.codeserver2_ipv4_address
  ttl     = 1 # Auto
  proxied = false
}

resource "cloudflare_record" "codeserver2_ipv6" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "AAAA"
  name    = "codeserver2"
  content = var.codeserver2_ipv6_address
  ttl     = 1 # Auto
  proxied = false
}
