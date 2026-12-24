resource "google_container_cluster" "this" {
  name                     = var.name
  location                 = var.location
  project                  = var.project_id
  network                  = var.network
  subnetwork               = var.subnetwork
  remove_default_node_pool = true
  initial_node_count       = 1

  release_channel { channel = var.release_channel }
  deletion_protection = false

  resource_labels = var.tags
}

resource "google_container_node_pool" "system" {
  name       = "system"
  location   = var.location
  cluster    = google_container_cluster.this.name
  project    = var.project_id
  node_count = var.node_count

  node_config {
    machine_type = var.machine_type
    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]
    labels       = var.tags
  }
}
