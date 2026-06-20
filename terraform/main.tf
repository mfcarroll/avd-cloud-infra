terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Enable the Artifact Registry API automatically
resource "google_project_service" "artifactregistry" {
  project            = var.project_id
  service            = "artifactregistry.googleapis.com"
  disable_on_destroy = false # Keeps the API enabled if we modify other infrastructure
}

# Persistent Google Artifact Registry for Custom Docker Images
resource "google_artifact_registry_repository" "docker_repo" {
  location      = var.region
  repository_id = "avd-custom-images"
  description   = "Private Docker repository for customized Android emulators"
  format        = "DOCKER"

  # 🛡️ Hard safety lock preventing accidental deletion via 'terraform destroy'
  lifecycle {
    prevent_destroy = true
  }

  # Force Terraform to wait until the API is fully enabled before creating the repo
  depends_on = [google_project_service.artifactregistry]
}

# Output the repository URL so you don't have to construct it manually later
output "repository_url" {
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/avd-custom-images"
  description = "The registry URL to use when tagging and pushing your Docker images"
}
