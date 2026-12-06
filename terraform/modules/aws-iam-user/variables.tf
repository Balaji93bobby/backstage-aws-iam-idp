variable "username" {
  type        = string
  description = "IAM username requested via Backstage"
}

variable "policy_arn" {
  type        = string
  description = "Pre-approved AWS managed policy ARN"
}

variable "requested_by" {
  type        = string
  description = "Backstage user entity that submitted the request"
}

variable "justification" {
  type        = string
  description = "Business justification recorded in Git audit trail"
}
