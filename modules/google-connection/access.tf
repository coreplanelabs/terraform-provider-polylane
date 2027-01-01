resource "google_project_service" "required" {
  for_each = toset([
    "alloydb.googleapis.com",
    "apigateway.googleapis.com",
    "artifactregistry.googleapis.com",
    "bigquery.googleapis.com",
    "bigtableadmin.googleapis.com",
    "cloudasset.googleapis.com",
    "cloudbuild.googleapis.com",
    "clouddeploy.googleapis.com",
    "cloudfunctions.googleapis.com",
    "cloudkms.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "cloudscheduler.googleapis.com",
    "cloudtrace.googleapis.com",
    "compute.googleapis.com",
    "container.googleapis.com",
    "dataflow.googleapis.com",
    "dataproc.googleapis.com",
    "dns.googleapis.com",
    "eventarc.googleapis.com",
    "file.googleapis.com",
    "iam.googleapis.com",
    "iamcredentials.googleapis.com",
    "logging.googleapis.com",
    "memcache.googleapis.com",
    "monitoring.googleapis.com",
    "pubsub.googleapis.com",
    "redis.googleapis.com",
    "run.googleapis.com",
    "secretmanager.googleapis.com",
    "serviceusage.googleapis.com",
    "spanner.googleapis.com",
    "sqladmin.googleapis.com",
    "sts.googleapis.com",
    "storage.googleapis.com",
    "vpcaccess.googleapis.com",
    "workflows.googleapis.com",
  ])
  project            = var.project_id
  service            = each.value
  disable_on_destroy = false
}

resource "google_project_service_identity" "pubsub" {
  provider   = google-beta
  project    = var.project_id
  service    = "pubsub.googleapis.com"
  depends_on = [google_project_service.required]
}

resource "google_project_service_identity" "cloudasset" {
  provider   = google-beta
  project    = var.project_id
  service    = "cloudasset.googleapis.com"
  depends_on = [google_project_service.required]
}

resource "google_project_iam_custom_role" "metadata" {
  project = var.project_id
  role_id = replace("${var.resource_prefix}_metadata", "-", "_")
  title   = "Polylane connection metadata"
  permissions = [
    "iam.serviceAccounts.get", "iam.workloadIdentityPoolProviders.get", "iam.roles.get",
    "storage.buckets.get", "storage.buckets.list", "cloudasset.feeds.get", "logging.sinks.get",
    "resourcemanager.projects.get", "serviceusage.services.use",
    "cloudtrace.traces.get", "cloudtrace.traces.list",
    "artifactregistry.repositories.get", "artifactregistry.repositories.list",
    "artifactregistry.dockerimages.get", "artifactregistry.dockerimages.list",
    "artifactregistry.packages.list", "artifactregistry.versions.list", "artifactregistry.tags.list",
    "alloydb.clusters.get", "alloydb.clusters.list", "alloydb.instances.get", "alloydb.instances.list"
  ]
  depends_on = [google_project_service.required]
}

resource "google_project_iam_member" "metadata" {
  project = var.project_id
  role    = google_project_iam_custom_role.metadata.name
  member  = google_service_account.reader.member
}

resource "google_project_iam_member" "gke_reader" {
  count   = var.gke_access_enabled ? 1 : 0
  project = var.project_id
  role    = "roles/container.viewer"
  member  = google_service_account.reader.member
}

resource "google_project_iam_custom_role" "gke_access" {
  count   = var.gke_access_enabled ? 1 : 0
  project = var.project_id
  role_id = replace("${var.resource_prefix}_gke", "-", "_")
  title   = "Polylane Kubernetes access"
  permissions = concat(
    ["container.pods.getLogs"],
    var.gke_operations_enabled ? ["container.nodes.update"] : []
  )
  depends_on = [google_project_service.required]
}

resource "google_project_iam_member" "gke_access" {
  count   = var.gke_access_enabled ? 1 : 0
  project = var.project_id
  role    = google_project_iam_custom_role.gke_access[0].name
  member  = google_service_account.reader.member
}

resource "google_project_iam_member" "gke_operator" {
  count   = var.gke_access_enabled && var.gke_operations_enabled ? 1 : 0
  project = var.project_id
  role    = "roles/container.developer"
  member  = google_service_account.reader.member
}
