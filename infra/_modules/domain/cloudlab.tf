locals {
  cloudlab_records = toset([
    "budget",
    "code",
    "hn4e",
    "netamos",
    "www",
  ])
}

# TODO remove/
resource "cloudflare_record" "cluster" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "A"
  name    = "cloudlab"
  content = "168.138.100.103"
  ttl     = 1 # Auto
  proxied = false
}

# TODO remove/
resource "cloudflare_record" "cluster_wildcard" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "A"
  name    = "*.cloudlab"
  content = "168.138.100.103"
  ttl     = 1 # Auto
  proxied = false
}

resource "cloudflare_record" "cloudlab" {
  for_each = local.cloudlab_records

  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "AAAA"
  name    = each.key
  content = var.cloudlab_ipv6_address
  ttl     = 1 # Auto
  proxied = true
}

resource "cloudflare_record" "production" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "AAAA"
  name    = "*.production"
  content = var.cloudlab_ipv6_address
  ttl     = 1 # Auto
  proxied = false
}

moved {
  from = cloudflare_record.home
  to   = cloudflare_record.cloudlab["www"]
}

moved {
  from = cloudflare_record.homelab_docs
  to   = cloudflare_record.cloudlab["homelab"]
}

moved {
  from = cloudflare_record.code
  to   = cloudflare_record.cloudlab["code"]
}

moved {
  from = cloudflare_record.budget
  to   = cloudflare_record.cloudlab["budget"]
}
