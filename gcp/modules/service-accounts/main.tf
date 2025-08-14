resource "google_service_account" "gke" {
  account_id = "lodash-gke-account"
  project    = var.project_id
}
