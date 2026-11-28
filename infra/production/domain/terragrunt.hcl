include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

terraform {
  source = "${find_in_parent_folders("_modules")}//domain"
}

locals {
  hosts = read_terragrunt_config(find_in_parent_folders("hosts.hcl")).locals
}

dependency "codeserver2" {
  config_path = "../oracle/legacy"
}

inputs = {
  cloudflare_account_id    = include.root.locals.secrets.cloudflare_account_id
  cloudflare_api_token     = include.root.locals.secrets.cloudflare_domain_api_token
  cloudlab_ipv6_address    = local.hosts.hetzner_metal["hetzner-metal-1"].ipv6_address
  codeserver2_ipv4_address = dependency.codeserver2.outputs.instance_public_ip
  codeserver2_ipv6_address = dependency.codeserver2.outputs.instance_public_ipv6
}
