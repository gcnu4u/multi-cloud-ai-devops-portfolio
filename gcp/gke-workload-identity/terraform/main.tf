terraform { required_providers { google = { source = "hashicorp/google", version = "~> 5.0" } } }
variable "project" { type = string }
variable "region" { type = string, default = "us-central1" }
provider "google" { project = var.project, region = var.region }

resource "google_container_cluster" "this" {
  name = "portfolio-gke"; location = var.region
  remove_default_node_pool = true; initial_node_count = 1
  workload_identity_config { workload_pool = "${var.project}.svc.id.goog" }
}
resource "google_artifact_registry_repository" "images" {
  location = var.region; repository_id = "apps"; format = "DOCKER"
}
resource "google_service_account" "app" { account_id = "gke-app", display_name = "GKE app" }
resource "google_service_account_iam_member" "wi" {
  service_account_id = google_service_account.app.name
  role = "roles/iam.workloadIdentityUser"
  member = "serviceAccount:${var.project}.svc.id.goog[default/sample-api]"
}
output "cluster" { value = google_container_cluster.this.name }
output "app_sa" { value = google_service_account.app.email }
