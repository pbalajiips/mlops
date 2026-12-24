module "aks" {
  source              = "../../modules/aks"
  providers           = { azurerm = azurerm }
  name                = "mlops-staging-aks"
  location            = var.azure_location
  resource_group_name = var.azure_resource_group_name
  dns_prefix          = "mlops-staging"
  subnet_id           = var.azure_subnet_id
  node_vm_size        = var.node_vm_size
  node_count          = var.node_count
  tags                = local.common_tags
}
module "gke" {
  source       = "../../modules/gke"
  providers    = { google = google }
  name         = "mlops-staging-gke"
  location     = var.gcp_location
  project_id   = var.gcp_project_id
  network      = var.gcp_network
  subnetwork   = var.gcp_subnetwork
  machine_type = var.gke_machine_type
  node_count   = var.node_count
  tags         = local.common_tags
}
module "eks" {
  source         = "../../modules/eks"
  providers      = { aws = aws }
  name           = "mlops-staging-eks"
  region         = var.aws_region
  subnet_ids     = var.aws_subnet_ids
  role_arn       = var.eks_cluster_role_arn
  node_role_arn  = var.eks_node_role_arn
  instance_types = [var.eks_instance_type]
  desired_size   = var.node_count
  min_size       = var.node_min_size
  max_size       = var.node_max_size
  tags           = local.common_tags
}
locals { common_tags = { environment = "staging", managed_by = "terraform", project = "mlops" } }
