variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region where resources will be deployed"
  type        = string
  default     = "West Europe"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "portfolio"
}