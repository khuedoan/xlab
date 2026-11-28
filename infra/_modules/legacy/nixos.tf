module "codeserver2" {
  source = "git::https://github.com/nix-community/nixos-anywhere.git//terraform/install?ref=1.13.0"

  flake           = var.nixos_flake
  instance_id     = module.instance.id
  target_host     = module.instance.public_ip
  target_user     = "ubuntu"
  ssh_private_key = tls_private_key.ssh.private_key_openssh
  copy_host_keys  = true
}
