variable "azure_subscription_id" { type = string }
variable "azure_location" { type = string }
variable "azure_resource_group_name" { type = string }
variable "azure_subnet_id" { type = string }
variable "gcp_project_id" { type = string }
variable "gcp_region" { type = string }
variable "gcp_location" { type = string }
variable "gcp_network" { type = string }
variable "gcp_subnetwork" { type = string }
variable "aws_region" { type = string }
variable "aws_profile" {
  type    = string
  default = null
}
variable "aws_subnet_ids" { type = list(string) }
variable "eks_cluster_role_arn" { type = string }
variable "eks_node_role_arn" { type = string }
variable "gke_machine_type" {
  type    = string
  default = "e2-standard-4"
}
variable "eks_instance_type" {
  type    = string
  default = "m6i.large"
}
variable "node_vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}
variable "node_count" {
  type    = number
  default = 2
}
variable "node_min_size" {
  type    = number
  default = 1
}
variable "node_max_size" {
  type    = number
  default = 4
}
