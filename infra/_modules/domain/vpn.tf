resource "cloudflare_record" "vpn" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "A"
  name    = "vpn"
  value   = "152.67.226.160"
  ttl     = 1 # Auto
}
