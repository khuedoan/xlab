locals {
  homecloud_ipv6_address = "2402:800:6379:b227:6e4b:90ff:fe31:9318"
  homecloud_records = toset([
    "cloud",
    "id.cloud",
  ])
}

resource "cloudflare_record" "homecloud_records" {
  for_each = local.homecloud_records

  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "AAAA"
  name    = each.key
  value   = local.homecloud_ipv6_address
  ttl     = 1 # Auto
  proxied = false
}
