include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules//github-oidc"
}

inputs = {
  name = "budgeting"

  roles = {
    github-actions-budgeting = {
      repository = "junipery17/budgeting"
      policy_definition = jsonencode({
        Version = "2012-10-17"
        Statement = [
          {
            Effect   = "Allow"
            Action   = "*"
            Resource = "*"
          }
        ]
      })
    }
  }
}
