include "root" {
  path = find_in_parent_folders("root.hcl")
}

# TODO refactor this after import
terraform {
  source = "${find_in_parent_folders("_modules")}//domain"
}
