include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules//ecs-service"
}

dependency "vpc" {
  config_path = "../vpc"
}

dependency "ecs_cluster" {
  config_path = "../ecs-cluster"
}

dependency "alb" {
  config_path = "../alb"
}

dependency "ecr" {
  config_path = "../ecr"
}

dependency "rds" {
  config_path = "../rds"
}

dependency "route53" {
  config_path = "../route53"
}

inputs = {
  name        = "budgeting"
  cluster_arn = dependency.ecs_cluster.outputs.cluster_arn
  image       = "${dependency.ecr.outputs.repository_url}:latest"

  vpc_id                = dependency.vpc.outputs.vpc_id
  subnet_ids            = values(dependency.vpc.outputs.private_subnet_ids)
  alb_security_group_id = dependency.alb.outputs.security_group_id
  target_group_arn      = dependency.alb.outputs.target_group_arn
  log_group_name        = dependency.ecs_cluster.outputs.log_group_name

  container_port = 8000
  desired_count  = 1

  environment_variables = {
    DATABASE_URL = "postgresql://${dependency.rds.outputs.username}:${dependency.rds.outputs.password}@${dependency.rds.outputs.endpoint}/${dependency.rds.outputs.db_name}"
    # The frontend is served from app.<domain> (see the static-site stack)
    CORS_ORIGINS = "https://app.${dependency.route53.outputs.zone_name}"
  }
}
