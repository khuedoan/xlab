resource "cloudflare_zone" "khuedoan_com" {
  account_id = var.cloudflare_account_id
  zone       = "khuedoan.com"
  plan       = "free"
}

resource "cloudflare_zone_settings_override" "settings" {
  zone_id = cloudflare_zone.khuedoan_com.id
  settings {
    always_use_https = "on"
    always_online    = "on"
  }
}

resource "cloudflare_ruleset" "redirects" {
  zone_id = cloudflare_zone.khuedoan_com.id
  name    = "Single Redirects"
  kind    = "zone"
  phase   = "http_request_dynamic_redirect"

  rules {
    ref         = "apex_to_www"
    description = "Redirect the apex domain to www"
    expression  = "http.host eq \"${cloudflare_zone.khuedoan_com.zone}\""
    action      = "redirect"
    enabled     = true

    action_parameters {
      from_value {
        status_code           = 302
        preserve_query_string = true

        target_url {
          expression = "concat(\"https://www.${cloudflare_zone.khuedoan_com.zone}\", http.request.uri.path)"
        }
      }
    }
  }
}

resource "cloudflare_record" "apex" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "A"
  name    = "@"
  content = "192.0.2.1"
  ttl     = 1 # Auto
  proxied = true
}

resource "cloudflare_record" "status" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "CNAME"
  name    = "status"
  content = "statuspage.betteruptime.com"
  ttl     = 1 # Auto
}

resource "cloudflare_record" "atproto" {
  zone_id = cloudflare_zone.khuedoan_com.id
  type    = "TXT"
  name    = "_atproto"
  content = "did=did:plc:ofttkfp5kimy6ewfox5ik52c"
  ttl     = 1 # Auto
}
