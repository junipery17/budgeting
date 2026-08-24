include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules//static-site"
}

dependency "route53" {
  config_path = "../route53"
}

inputs = {
  name = "budgeting-frontend-production"

  # Frontend served at app.<domain>; the apex points at the ALB (API).
  # Covered by the *.<domain> SAN on the certificate.
  domain_name     = "app.${dependency.route53.outputs.zone_name}"
  certificate_arn = dependency.route53.outputs.certificate_arn
  zone_id         = dependency.route53.outputs.zone_id
}
