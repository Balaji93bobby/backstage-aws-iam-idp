resource "aws_iam_user" "this" {
  name          = var.username
  path          = "/idp-managed/"
  force_destroy = true

  tags = {
    ManagedBy     = "Backstage-Atlantis-Terraform"
    RequestedBy   = var.requested_by
    Justification = var.justification
  }
}

resource "aws_iam_user_policy_attachment" "managed" {
  for_each   = toset(var.policy_arns)
  user       = aws_iam_user.this.name
  policy_arn = each.value
}
