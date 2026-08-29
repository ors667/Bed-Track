# Called module fixture (gen2 GH Docs module-rule): a real module call whose
# directory carries vendored third-party documentation. The module declares
# no resources, so the resource graph is unchanged.
module "vpc" {
  source = "./modules/vpc"
  name   = "bedtrack"
}

module "extra" {
  source = "./modules/extra"
  name   = "bedtrack-extra"
}
