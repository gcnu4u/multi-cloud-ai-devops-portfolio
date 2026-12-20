terraform { required_providers { google = { source = "hashicorp/google", version = "~> 5.0" } } }
variable "project" { type = string }
variable "region" { type = string, default = "us-central1" }
variable "image" { type = string }
provider "google" { project = var.project, region = var.region }

resource "google_service_account" "run" {
  account_id = "vertex-rag-run"; display_name = "Vertex RAG Cloud Run"
}
resource "google_project_iam_member" "aiplatform" {
  project = var.project; role = "roles/aiplatform.user"
  member = "serviceAccount:${google_service_account.run.email}"
}
resource "google_cloud_run_v2_service" "rag" {
  name = "vertex-rag"; location = var.region
  template {
    service_account = google_service_account.run.email
    containers { image = var.image }
  }
}
output "service_uri" { value = google_cloud_run_v2_service.rag.uri }
