variable "github_owner" {
  description = "GitHub organization or user"
  type        = string
  default     = "JuCollet"
}

variable "service_repo" {
  description = "Name of the application repository"
  type        = string
  default     = "quori-service"
}

variable "infra_repo" {
  description = "Name of the infrastructure repository"
  type        = string
  default     = "quori-infra"
}
