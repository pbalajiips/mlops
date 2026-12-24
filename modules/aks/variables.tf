variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "dns_prefix" { type = string }
variable "kubernetes_version" {
  type    = string
  default = null
}
variable "subnet_id" { type = string }
variable "node_vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}
variable "node_count" {
  type    = number
  default = 2
}
variable "tags" {
  type    = map(string)
  default = {}
}
