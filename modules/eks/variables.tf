variable "name" { type = string }
variable "region" { type = string }
variable "subnet_ids" { type = list(string) }
variable "role_arn" { type = string }
variable "kubernetes_version" {
  type    = string
  default = "1.30"
}
variable "node_role_arn" { type = string }
variable "instance_types" {
  type    = list(string)
  default = ["m6i.large"]
}
variable "desired_size" {
  type    = number
  default = 2
}
variable "min_size" {
  type    = number
  default = 1
}
variable "max_size" {
  type    = number
  default = 4
}
variable "tags" {
  type    = map(string)
  default = {}
}
