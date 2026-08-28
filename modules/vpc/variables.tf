# ---------------------------------------------------------------------------
# Third-party attribution
#
# The documentation vendored alongside this module -- README.md, CHANGELOG.md
# and LICENSE -- is copied verbatim from the upstream open-source module
# terraform-aws-modules/terraform-aws-vpc
# (https://github.com/terraform-aws-modules/terraform-aws-vpc) at commit
# d7cf0f1cc96561060710c22ca2100c5428e2ddc2, and is used under the Apache
# License 2.0. The full license text is in LICENSE in this directory. No
# upstream Terraform code is vendored here; the .tf files in this directory
# are BedTrack's own and declare no resources or data sources.
# ---------------------------------------------------------------------------

variable "name" {
  description = "Name prefix applied to networking resources managed by this module"
  type        = string
}
