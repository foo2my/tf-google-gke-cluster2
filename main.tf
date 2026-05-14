terraform {
  backend "gcs" {
    bucket = "foo2my-secret"
    prefix = "terraform/state"
  }
}

module "gke_cluster" {
  source         = "github.com/foo2my/tf-google-gke-cluster"
  GOOGLE_REGION  = var.GOOGLE_REGION
  GOOGLE_PROJECT = var.GOOGLE_PROJECT
  GKE_NUM_NODES  = 2
}
