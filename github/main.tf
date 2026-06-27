terraform {
  required_version = ">= 1.12.0"

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  owner = var.github_owner
}

resource "github_branch_protection" "service_master" {
  repository_id = var.service_repo
  pattern       = "master"

  required_pull_request_reviews {
    required_approving_review_count = 0
    dismiss_stale_reviews           = true
  }

  allows_force_pushes = false
  allows_deletions    = false
  enforce_admins      = true
}

resource "github_branch_protection" "infra_master" {
  repository_id = var.infra_repo
  pattern       = "master"

  required_pull_request_reviews {
    required_approving_review_count = 0
    dismiss_stale_reviews           = true
  }

  allows_force_pushes = false
  allows_deletions    = false
  enforce_admins      = true
}
