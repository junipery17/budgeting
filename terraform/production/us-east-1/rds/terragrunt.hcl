include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules//rds"
}

dependency "vpc" {
  config_path = "../vpc"
}

inputs = {
  name       = "budgeting"
  vpc_id     = dependency.vpc.outputs.vpc_id
  subnet_ids = values(dependency.vpc.outputs.private_subnet_ids)

  db_name  = "budgeting"
  username = "budgeting"

  # Allow anything inside the VPC (the ECS tasks) to reach postgres. Referencing
  # the service security group here would create a dependency cycle, since the
  # service needs the DB endpoint for its DATABASE_URL.
  allowed_cidr_blocks = [dependency.vpc.outputs.vpc_cidr_block]
}
