provider "azurerm" {
  features {}
  subscription_id = var.azure_subscription_id
}
provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}
