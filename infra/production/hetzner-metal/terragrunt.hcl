include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

terraform {
  source = "${find_in_parent_folders("_modules")}//hetzner-metal"
}

locals {
  hosts = read_terragrunt_config(find_in_parent_folders("hosts.hcl")).locals
}

inputs = {
  hosts = local.hosts.hetzner_metal
}
