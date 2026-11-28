variable "cloudflare_account_id" {
  type = string
}

variable "cloudflare_api_token" {
  type      = string
  sensitive = true
  nullable  = false

  validation {
    condition     = trimspace(var.cloudflare_api_token) != ""
    error_message = "The Cloudflare API token must not be empty."
  }
}

variable "cloudlab_ipv6_address" {
  type = string
}

variable "codeserver2_ipv4_address" {
  type = string
}

variable "codeserver2_ipv6_address" {
  type = string
}
