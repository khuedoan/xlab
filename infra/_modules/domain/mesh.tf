locals {
  yggdrasil_peers = {
    ryzentower  = "203:8db:54e2:a9f:7925:10d6:4732:8736"
    thinkpadz13 = "200:efdc:8613:9e9d:bc9:39f9:81d4:da1b"
  }
}

resource "cloudflare_record" "yggdrasil" {
  for_each = local.yggdrasil_peers

  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "AAAA"
  name    = "${each.key}.mesh"
  content = each.value
  ttl     = 1 # Auto
  proxied = false
}
