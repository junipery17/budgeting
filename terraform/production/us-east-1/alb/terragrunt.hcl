include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules//alb"
}

dependency "vpc" {
  config_path = "../vpc"
}

dependency "route53" {
  config_path = "../route53"
}

inputs = {
  name       = "budgeting"
  vpc_id     = dependency.vpc.outputs.vpc_id
  subnet_ids = values(dependency.vpc.outputs.public_subnet_ids)

  certificate_arn = dependency.route53.outputs.certificate_arn
  zone_id         = dependency.route53.outputs.zone_id
  domain_name     = dependency.route53.outputs.zone_name

  # FastAPI app listens on 8000 (see Dockerfile)
  target_port       = 8000
  health_check_path = "/health"
}
