resource "cloudflare_zone" "khuedoan_com" {
  zone = "khuedoan.com"
  plan = "free"
}

resource "cloudflare_zone_settings_override" "settings" {
  zone_id = cloudflare_zone.khuedoan_com.id
  settings {
    always_use_https = "on"
    always_online    = "on"
  }
}

resource "cloudflare_page_rule" "www" {
  zone_id = cloudflare_zone.khuedoan_com.id
  target  = "${cloudflare_zone.khuedoan_com.zone}/*"
  actions {
    forwarding_url {
      url         = "https://www.${cloudflare_zone.khuedoan_com.zone}/$1"
      status_code = 302
    }
  }
}

resource "cloudflare_record" "apex" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "A"
  name    = "@"
  value   = "192.0.2.1"
  ttl     = 1 # Auto
  proxied = true
}

resource "cloudflare_record" "status" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "CNAME"
  name    = "status"
  value   = "statuspage.betteruptime.com"
  ttl     = 1 # Auto
}

resource "cloudflare_record" "atproto" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "TXT"
  name    = "_atproto"
  value   = "did=did:plc:ofttkfp5kimy6ewfox5ik52c"
  ttl     = 1 # Auto
}
