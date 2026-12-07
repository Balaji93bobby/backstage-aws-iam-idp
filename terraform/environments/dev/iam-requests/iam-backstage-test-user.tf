module "iam_user_backstage_test_user" {
  source = "../../../../../modules/aws-iam-user"

  username      = "backstage-test-user"
  policy_arn    = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
  requested_by  = ""
  justification = "Testing user creation via backstage"
}
