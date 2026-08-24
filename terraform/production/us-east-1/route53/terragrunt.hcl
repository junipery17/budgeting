include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules//route53"
}

inputs = {
  # Subdomain zone: after the first apply, add an NS record for
  # budgeting.juniperyu.ca in the parent juniperyu.ca zone pointing at this
  # zone's name_servers output so the ACM certificate can validate.
  domain_name               = "budgeting.juniperyu.ca"
  subject_alternative_names = ["*.budgeting.juniperyu.ca"]
}
