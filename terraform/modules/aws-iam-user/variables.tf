variable "username" {
  type = string
}
variable "policy_arns" {
  type    = list(string)
  default = []
}
variable "requested_by" {
  type = string
}
variable "justification" {
  type = string
}
