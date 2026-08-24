include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules//vpc"
}

inputs = {
  name     = "budgeting"
  vpc_cidr = "10.0.0.0/16"

  subnets = {
    "use1-az1" = {
      public  = "10.0.0.0/24"
      private = "10.0.16.0/24"
    }
    "use1-az2" = {
      public  = "10.0.1.0/24"
      private = "10.0.17.0/24"
    }
  }
}
