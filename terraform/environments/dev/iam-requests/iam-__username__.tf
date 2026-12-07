module "iam_user_backstage_test_user_2" {
  source = "../../../modules/aws-iam-user"

  username      = "backstage-test-user-2"
  policy_arn    = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
  requested_by  = "backstage-guest"
  justification = "Testing user creation via backstage"
}
