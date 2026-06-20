variable "project_id" {
  type        = string
  description = "The Google Cloud Project ID where infrastructure will be deployed"
}

variable "region" {
  type        = string
  default     = "us-central1"
  description = "The target GCP region for the repository"
}
