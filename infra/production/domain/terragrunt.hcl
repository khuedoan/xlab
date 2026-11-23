include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

# TODO refactor this after import
terraform {
  source = "${find_in_parent_folders("_modules")}//domain"
}

inputs = {
  cloudflare_account_id = include.root.locals.secrets.cloudflare_account_id
  cloudflare_api_token  = include.root.locals.secrets.cloudflare_domain_api_token
}
