include "root" {
  path   = find_in_parent_folders("root.hcl")
  expose = true
}

locals {
  dotfiles = "github:khuedoan/dotfiles"
  host     = "codeserver2"
}

terraform {
  source = "${find_in_parent_folders("_modules")}//legacy"

  before_hook "check_boot_disk" {
    commands = ["apply"]
    execute  = ["nix", "eval", "--raw", "${local.dotfiles}#nixosConfigurations.${local.host}.config.disko.devices.disk.main.device"]
  }
}

inputs = {
  tenancy_ocid   = include.root.locals.secrets.oracle_tenancy_ocid
  vault_password = include.root.locals.secrets.vault_password
  nixos_flake    = "${local.dotfiles}#${local.host}"
}
