# GitHub Actions OIDC Provider

resource "aws_iam_openid_connect_provider" "github" {
  url            = "https://token.actions.githubusercontent.com"
  client_id_list = ["sts.amazonaws.com"]
  # This is a placeholder thumbprint. This is no longer required for AWS to verify the OIDC provider specifically for GitHub Actions.
  thumbprint_list = ["ffffffffffffffffffffffffffffffffffffffff"]

  tags = {
    Name        = "${var.name}-github-oidc"
    Environment = var.environment
  }
}

# GitHub Actions IAM Roles

data "aws_iam_policy_document" "github_assume_role" {
  for_each = var.roles

  statement {
    effect = "Allow"

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    actions = ["sts:AssumeRoleWithWebIdentity"]

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:${each.value.repository}:*"]
    }
  }
}

resource "aws_iam_role" "github" {
  for_each = var.roles

  name               = each.key
  assume_role_policy = data.aws_iam_policy_document.github_assume_role[each.key].json

  tags = {
    Name        = each.key
    Environment = var.environment
  }
}

resource "aws_iam_policy" "github" {
  for_each = var.roles

  name   = each.key
  policy = each.value.policy_definition
}

resource "aws_iam_role_policy_attachment" "github" {
  for_each = var.roles

  policy_arn = aws_iam_policy.github[each.key].arn
  role       = aws_iam_role.github[each.key].name
}
